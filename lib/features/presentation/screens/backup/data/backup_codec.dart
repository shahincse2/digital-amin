import 'dart:convert';

import '../../amin_profile/models/amin_profile.dart';
import '../../history/data/history_json.dart';
import '../../history/domain/entities/measurement_history.dart';
import '../../land_price/data/land_price_json.dart';
import '../../land_price/models/land_price_record.dart';
import '../../partition/data/partition_json.dart';
import '../../partition/models/partition_record.dart';
import '../../plot/data/plot_json.dart';
import '../../plot/domain/entities/plot.dart';

/// ব্যাকআপ ফাইল কেন পড়া গেল না।
enum BackupProblem {
  /// ডিজিটাল আমিনের ফাইল নয়।
  notBackup,

  /// অ্যাপের নতুন সংস্করণে বানানো।
  tooNew,

  /// নষ্ট বা অসম্পূর্ণ।
  corrupt,
}

class BackupException implements Exception {
  const BackupException(this.problem);

  final BackupProblem problem;

  @override
  String toString() => 'BackupException($problem)';
}

/// ব্যাকআপ ফাইল থেকে পড়া তথ্য।
class BackupData {
  const BackupData({
    required this.plots,
    required this.history,
    this.prices = const [],
    this.partitions = const [],
    this.aminProfile,
    this.skipped = 0,
  });

  final List<Plot> plots;
  final List<MeasurementHistory> history;

  /// সেভ করা জমির মূল্যের হিসাব (পুরোনো ফাইলে থাকে না)।
  final List<LandPriceRecord> prices;

  /// সেভ করা জমির বাটোয়ারা (পুরোনো ফাইলে থাকে না)।
  final List<PartitionRecord> partitions;

  /// আমিনের তথ্য; ফাইলে না থাকলে `null`।
  final AminProfile? aminProfile;

  /// পড়া যায়নি বলে বাদ পড়া রেকর্ডের সংখ্যা।
  final int skipped;

  bool get isEmpty =>
      plots.isEmpty &&
      history.isEmpty &&
      prices.isEmpty &&
      partitions.isEmpty &&
      aminProfile == null;
}

/// ব্যাকআপ ফাইলের ফরম্যাট: একটি খামে (envelope) অ্যাপের নাম, ফরম্যাটের সংস্করণ,
/// সময়, চেকসাম ও আসল তথ্য (`payload`)।
///
/// চেকসাম শুধু ফাইল নষ্ট হয়েছে কি না ধরার জন্য, নিরাপত্তার জন্য নয়।
abstract final class BackupCodec {
  static const appId = 'digital_amin';

  /// এই অ্যাপ যে ফরম্যাট পর্যন্ত পড়তে পারে।
  static const formatVersion = 1;

  static String encode({
    required List<Plot> plots,
    required List<MeasurementHistory> history,
    required DateTime now,
    List<LandPriceRecord> prices = const [],
    List<PartitionRecord> partitions = const [],
    AminProfile? aminProfile,
  }) {
    final payload = <String, dynamic>{
      'plots': [for (final plot in plots) plotToJson(plot)],
      'history': [for (final item in history) historyToJson(item)],
      if (prices.isNotEmpty)
        'prices': [for (final item in prices) landPriceToJson(item)],
      if (partitions.isNotEmpty)
        'partitions': [for (final item in partitions) partitionToJson(item)],
      if (aminProfile != null && !aminProfile.isEmpty)
        'aminProfile': aminProfile.toJson(),
    };
    final envelope = <String, dynamic>{
      'app': appId,
      'formatVersion': formatVersion,
      'exportedAt': now.toUtc().toIso8601String(),
      'checksum': _checksum(payload),
      'payload': payload,
    };
    return const JsonEncoder.withIndent('  ').convert(envelope);
  }

  /// [text] পড়ে। ঠিক না হলে [BackupException] দেয়; কোনো রেকর্ড পড়া না গেলে
  /// সেটা বাদ দিয়ে [BackupData.skipped]-এ গোনে।
  static BackupData decode(String text) {
    final Object? root;
    try {
      root = jsonDecode(text);
    } on FormatException {
      throw const BackupException(BackupProblem.notBackup);
    }

    if (root is! Map<String, dynamic> || root['app'] != appId) {
      throw const BackupException(BackupProblem.notBackup);
    }

    final version = root['formatVersion'];
    if (version is! int) throw const BackupException(BackupProblem.corrupt);
    if (version > formatVersion) {
      throw const BackupException(BackupProblem.tooNew);
    }

    final payload = root['payload'];
    if (payload is! Map<String, dynamic> ||
        root['checksum'] != _checksum(payload)) {
      throw const BackupException(BackupProblem.corrupt);
    }

    var skipped = 0;
    List<T> read<T>(
      Object? raw,
      T Function(Map<String, dynamic> json) decodeItem,
    ) {
      if (raw is! List<dynamic>) {
        throw const BackupException(BackupProblem.corrupt);
      }
      final items = <T>[];
      for (final item in raw) {
        try {
          if (item is! Map<String, dynamic>) throw const FormatException();
          items.add(decodeItem(item));
        } on Object {
          skipped++;
        }
      }
      return items;
    }

    final plots = read(payload['plots'], plotFromJson);
    final history = read(payload['history'], historyFromJson);
    // পুরোনো ফাইলে "prices"/"aminProfile" থাকে না; তখন ফাঁকা।
    final prices = payload.containsKey('prices')
        ? read(payload['prices'], landPriceFromJson)
        : <LandPriceRecord>[];
    final partitions = payload.containsKey('partitions')
        ? read(payload['partitions'], partitionFromJson)
        : <PartitionRecord>[];
    final profileJson = payload['aminProfile'];
    final profile = profileJson is Map<String, dynamic>
        ? AminProfile.fromJson(profileJson)
        : null;
    return BackupData(
      plots: plots,
      history: history,
      prices: prices,
      partitions: partitions,
      aminProfile: profile == null || profile.isEmpty ? null : profile,
      skipped: skipped,
    );
  }

  /// FNV-1a (৩২ বিট), যা লেখার প্রতিটি বাইট থেকে একটি সংখ্যা বানায়।
  static String _checksum(Map<String, dynamic> payload) {
    var hash = 0x811c9dc5;
    for (final byte in utf8.encode(jsonEncode(payload))) {
      hash = ((hash ^ byte) * 0x01000193) & 0xffffffff;
    }
    return hash.toRadixString(16).padLeft(8, '0');
  }
}
