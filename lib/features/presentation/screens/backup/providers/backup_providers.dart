import 'package:digital_amin/core/clock/clock_provider.dart';
import 'package:digital_amin/core/files/backup_file_picker.dart';
import 'package:digital_amin/core/files/backup_file_saver.dart';
import 'package:digital_amin/core/share/share_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../amin_profile/models/amin_profile.dart';
import '../../amin_profile/providers/amin_profile_provider.dart';
import '../../history/domain/entities/measurement_history.dart';
import '../../history/presentation/providers/history_providers.dart';
import '../../land_price/models/land_price_record.dart';
import '../../land_price/providers/land_price_history_provider.dart';
import '../../partition/models/partition_record.dart';
import '../../partition/providers/partition_history_provider.dart';
import '../../plot/domain/entities/plot.dart';
import '../../plot/presentation/providers/plot_providers.dart';
import '../data/backup_codec.dart';

/// ব্যাকআপ বানানোর ফল।
sealed class BackupOutcome {
  const BackupOutcome();
}

final class BackupCreated extends BackupOutcome {
  const BackupCreated({
    required this.plots,
    required this.history,
    this.prices = 0,
    this.partitions = 0,
    this.hasProfile = false,
    this.savedTo,
  });

  final int plots;
  final int history;

  /// ব্যাকআপে থাকা সেভ করা মূল্যের সংখ্যা।
  final int prices;

  /// ব্যাকআপে থাকা সেভ করা বাটোয়ারার সংখ্যা।
  final int partitions;

  /// আমিন প্রোফাইল ব্যাকআপে আছে কি না।
  final bool hasProfile;

  /// ফোনে সেভ করলে ফাইলের জায়গা; শেয়ার করলে `null`।
  final String? savedTo;
}

/// ব্যাকআপ করার মতো কিছু নেই।
final class BackupNothing extends BackupOutcome {
  const BackupNothing();
}

final class BackupFailed extends BackupOutcome {
  const BackupFailed();
}

/// ফিরিয়ে আনার ফল।
sealed class RestoreOutcome {
  const RestoreOutcome();
}

final class RestoreDone extends RestoreOutcome {
  const RestoreDone({
    required this.plots,
    required this.history,
    required this.skipped,
    this.prices = 0,
    this.partitions = 0,
    this.profileRestored = false,
  });

  final int plots;
  final int history;
  final int skipped;
  final int prices;
  final int partitions;

  /// আমিন প্রোফাইল ফিরেছে কি না (ফোনে আগে থেকে প্রোফাইল থাকলে সেটা বদলায় না)।
  final bool profileRestored;
}

/// ব্যবহারকারী কোনো ফাইল বাছেননি।
final class RestoreCancelled extends RestoreOutcome {
  const RestoreCancelled();
}

final class RestoreInvalid extends RestoreOutcome {
  const RestoreInvalid(this.problem);

  final BackupProblem problem;
}

final class RestoreFailed extends RestoreOutcome {
  const RestoreFailed();
}

/// ব্যাকআপ বানানো ও ফিরিয়ে আনার কাজ।
///
/// ফিরিয়ে আনা যোগ করার ধরনে হয়: আগের কিছু মোছে না; একই id থাকলে ফাইলের রেকর্ড
/// বসে। ফাইল পুরো পড়ে ঠিক আছে দেখার পরেই সেভ শুরু হয়।
class BackupActions {
  BackupActions(this._ref);

  final Ref _ref;

  /// ব্যাকআপে যাওয়ার সব তথ্য; কিছুই না থাকলে `null`।
  Future<
    ({
      List<Plot> plots,
      List<MeasurementHistory> history,
      List<LandPriceRecord> prices,
      List<PartitionRecord> partitions,
      AminProfile? profile,
    })?
  >
  _snapshot() async {
    final plots = await _ref.read(plotsProvider.future);
    final history = await _ref.read(historyProvider.future);
    final prices = _ref.read(landPriceHistoryProvider);
    final partitions = _ref.read(partitionHistoryProvider);
    final profile = _ref.read(aminProfileProvider);
    final savedProfile = profile.isEmpty ? null : profile;
    if (plots.isEmpty &&
        history.isEmpty &&
        prices.isEmpty &&
        partitions.isEmpty &&
        savedProfile == null) {
      return null;
    }
    return (
      plots: plots,
      history: history,
      prices: prices,
      partitions: partitions,
      profile: savedProfile,
    );
  }

  String _encode(
    ({
      List<Plot> plots,
      List<MeasurementHistory> history,
      List<LandPriceRecord> prices,
      List<PartitionRecord> partitions,
      AminProfile? profile,
    })
    data,
    DateTime now,
  ) => BackupCodec.encode(
    plots: data.plots,
    history: data.history,
    prices: data.prices,
    partitions: data.partitions,
    aminProfile: data.profile,
    now: now,
  );

  Future<BackupOutcome> create() async {
    try {
      final data = await _snapshot();
      if (data == null) return const BackupNothing();

      final now = _ref.read(clockProvider)();
      final content = _encode(data, now);
      await _ref
          .read(shareServiceProvider)
          .shareFile(
            fileName: fileName(now),
            content: content,
            text: 'Digital Amin backup',
          );
      return BackupCreated(
        plots: data.plots.length,
        history: data.history.length,
        prices: data.prices.length,
        partitions: data.partitions.length,
        hasProfile: data.profile != null,
      );
    } on Exception catch (error, stack) {
      debugPrint('[Backup] create failed: $error\n$stack');
      return const BackupFailed();
    }
  }

  /// ব্যাকআপ ফাইল ফোনের ডাউনলোড ফোল্ডারে সেভ করে।
  Future<BackupOutcome> saveToDevice() async {
    try {
      final data = await _snapshot();
      if (data == null) return const BackupNothing();

      final now = _ref.read(clockProvider)();
      final path = await _ref
          .read(backupFileSaverProvider)
          .saveText(fileName: fileName(now), content: _encode(data, now));
      return BackupCreated(
        plots: data.plots.length,
        history: data.history.length,
        prices: data.prices.length,
        partitions: data.partitions.length,
        hasProfile: data.profile != null,
        savedTo: path,
      );
    } on Exception catch (error, stack) {
      debugPrint('[Backup] save to device failed: $error\n$stack');
      return const BackupFailed();
    }
  }

  /// ব্যাকআপের লেখা (ফাইল ছাড়া কপি-পেস্টের জন্য); কিছু না থাকলে বা না পারলে `null`।
  Future<({String text, int plots, int history})?> backupText() async {
    try {
      final data = await _snapshot();
      if (data == null) return null;

      final text = _encode(data, _ref.read(clockProvider)());
      return (
        text: text,
        plots: data.plots.length,
        history: data.history.length,
      );
    } on Exception catch (error, stack) {
      debugPrint('[Backup] text failed: $error\n$stack');
      return null;
    }
  }

  /// ফাইল বেছে নিয়ে ফিরিয়ে আনে।
  Future<RestoreOutcome> restore() async {
    final String? text;
    try {
      text = await _ref.read(backupFilePickerProvider).pickText();
    } on FormatException {
      return const RestoreInvalid(BackupProblem.notBackup);
    } on Exception catch (error, stack) {
      // যেমন ফাইল-বাছাইয়ের প্লাগিন চালু না থাকলে (অ্যাপ নতুন করে বিল্ড না করলে)।
      debugPrint('[Backup] picking the file failed: $error\n$stack');
      return const RestoreFailed();
    }
    if (text == null) return const RestoreCancelled();
    return restoreFromText(text);
  }

  /// [text] (ব্যাকআপের লেখা) পড়ে ফিরিয়ে আনে।
  Future<RestoreOutcome> restoreFromText(String text) async {
    final BackupData data;
    try {
      data = BackupCodec.decode(text);
    } on BackupException catch (error) {
      return RestoreInvalid(error.problem);
    }

    try {
      final plots = _ref.read(plotsProvider.notifier);
      for (final plot in data.plots) {
        await plots.save(plot);
      }
      final history = _ref.read(historyProvider.notifier);
      for (final item in data.history) {
        await history.add(item);
      }
      final prices = _ref.read(landPriceHistoryProvider.notifier);
      for (final item in data.prices) {
        await prices.add(item);
      }
      final partitions = _ref.read(partitionHistoryProvider.notifier);
      for (final item in data.partitions) {
        await partitions.add(item);
      }
      // ফোনে আগে থেকে আমিন প্রোফাইল থাকলে সেটা বদলাই না।
      final profile = data.aminProfile;
      final restoreProfile =
          profile != null && _ref.read(aminProfileProvider).isEmpty;
      if (restoreProfile) {
        await _ref.read(aminProfileProvider.notifier).save(profile);
      }
      return RestoreDone(
        plots: data.plots.length,
        history: data.history.length,
        skipped: data.skipped,
        prices: data.prices.length,
        partitions: data.partitions.length,
        profileRestored: restoreProfile,
      );
    } on Exception catch (error, stack) {
      debugPrint('[Backup] restore failed: $error\n$stack');
      return const RestoreFailed();
    }
  }

  /// যেমন `digital_amin_backup_2026-12-18.json`।
  static String fileName(DateTime now) {
    String two(int value) => value.toString().padLeft(2, '0');
    return 'digital_amin_backup_${now.year}-${two(now.month)}-${two(now.day)}.json';
  }
}

final backupActionsProvider = Provider<BackupActions>(BackupActions.new);
