import 'dart:typed_data';

import 'package:digital_amin/core/clock/clock_provider.dart';
import 'package:digital_amin/core/files/backup_file_picker.dart';
import 'package:digital_amin/core/share/share_service.dart';
import 'package:digital_amin/core/storage/preferences_provider.dart';
import 'package:digital_amin/features/presentation/screens/amin_profile/models/amin_profile.dart';
import 'package:digital_amin/features/presentation/screens/amin_profile/providers/amin_profile_provider.dart';
import 'package:digital_amin/features/presentation/screens/backup/data/backup_codec.dart';
import 'package:digital_amin/features/presentation/screens/backup/providers/backup_providers.dart';
import 'package:digital_amin/features/presentation/screens/converter/models/land_unit.dart';
import 'package:digital_amin/features/presentation/screens/land_price/models/land_price_record.dart';
import 'package:digital_amin/features/presentation/screens/land_price/providers/land_price_history_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _now = DateTime(2026, 12, 28, 9);

LandPriceRecord _price(String id, {double total = 500000}) => LandPriceRecord(
  id: id,
  createdAt: DateTime.utc(2026, 3),
  price: 100000,
  priceUnit: LandUnit.shotok,
  amount: 5,
  amountUnit: LandUnit.shotok,
  total: total,
);

class _FakeShare implements ShareService {
  @override
  Future<void> shareText(String text) async {}

  @override
  Future<void> shareFile({
    required String fileName,
    required String content,
    required String text,
  }) async {}

  @override
  Future<void> sharePdf({
    required String fileName,
    required Uint8List bytes,
    required String text,
  }) async {}
}

class _FakePicker implements BackupFilePicker {
  _FakePicker(this.text);

  final String? text;

  @override
  Future<String?> pickText() async => text;
}

Future<ProviderContainer> _container({String? pickedText}) async {
  SharedPreferences.setMockInitialValues({});
  final preferences = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(preferences),
      clockProvider.overrideWithValue(() => _now),
      backupFilePickerProvider.overrideWithValue(_FakePicker(pickedText)),
      shareServiceProvider.overrideWithValue(_FakeShare()),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  const profile = AminProfile(name: 'করিম', mobile: '01700000000');

  group('BackupCodec: মূল্য ও আমিন প্রোফাইল', () {
    test('লিখে আবার পড়লে মূল্য ও প্রোফাইল ফেরে', () {
      final text = BackupCodec.encode(
        plots: const [],
        history: const [],
        prices: [_price('a'), _price('b', total: 1)],
        aminProfile: profile,
        now: _now,
      );

      final data = BackupCodec.decode(text);

      expect(data.prices.map((e) => e.id), ['a', 'b']);
      expect(data.prices.first.total, 500000);
      expect(data.prices.first.priceUnit, LandUnit.shotok);
      expect(data.aminProfile?.name, 'করিম');
      expect(data.isEmpty, isFalse);
    });

    test('পুরোনো ফাইলে (মূল্য/প্রোফাইল ছাড়া) ফাঁকা মূল্য ও null প্রোফাইল', () {
      final text = BackupCodec.encode(
        plots: const [],
        history: const [],
        now: _now,
      );

      final data = BackupCodec.decode(text);

      expect(data.prices, isEmpty);
      expect(data.aminProfile, isNull);
      expect(data.isEmpty, isTrue);
    });

    test('শুধু মূল্য থাকলেও ফাইল ফাঁকা গণ্য হয় না', () {
      final text = BackupCodec.encode(
        plots: const [],
        history: const [],
        prices: [_price('a')],
        now: _now,
      );

      expect(BackupCodec.decode(text).isEmpty, isFalse);
    });
  });

  group('BackupActions: মূল্য ও আমিন প্রোফাইল', () {
    test('ব্যাকআপ নিয়ে অন্য ফোনে ফেরালে মূল্য ও প্রোফাইল আসে', () async {
      final source = await _container();
      await source.read(landPriceHistoryProvider.notifier).add(_price('a'));
      await source.read(aminProfileProvider.notifier).save(profile);
      final backup = await source.read(backupActionsProvider).backupText();
      expect(backup, isNotNull);

      final target = await _container();
      final outcome = await target
          .read(backupActionsProvider)
          .restoreFromText(backup!.text);

      expect(outcome, isA<RestoreDone>());
      final done = outcome as RestoreDone;
      expect(done.prices, 1);
      expect(done.profileRestored, isTrue);
      expect(target.read(landPriceHistoryProvider).single.id, 'a');
      expect(target.read(aminProfileProvider).name, 'করিম');
    });

    test('ফোনে আগে থেকে প্রোফাইল থাকলে ফাইলের প্রোফাইল বসে না', () async {
      final source = await _container();
      await source.read(aminProfileProvider.notifier).save(profile);
      final backup = await source.read(backupActionsProvider).backupText();

      final target = await _container();
      await target
          .read(aminProfileProvider.notifier)
          .save(const AminProfile(name: 'রহিম'));
      final outcome = await target
          .read(backupActionsProvider)
          .restoreFromText(backup!.text);

      expect((outcome as RestoreDone).profileRestored, isFalse);
      expect(target.read(aminProfileProvider).name, 'রহিম');
    });

    test('একই id-র মূল্য কপি হয় না, আগের মূল্য মোছে না', () async {
      final source = await _container();
      await source.read(landPriceHistoryProvider.notifier).add(_price('a'));
      final backup = await source.read(backupActionsProvider).backupText();

      final target = await _container();
      final prices = target.read(landPriceHistoryProvider.notifier);
      await prices.add(_price('a', total: 1));
      await prices.add(_price('z'));
      await target.read(backupActionsProvider).restoreFromText(backup!.text);

      final ids = target.read(landPriceHistoryProvider).map((e) => e.id);
      expect(ids, unorderedEquals(['a', 'z']));
    });

    test('শুধু মূল্য থাকলেও ব্যাকআপ হয়', () async {
      final container = await _container();
      await container.read(landPriceHistoryProvider.notifier).add(_price('a'));

      final outcome = await container.read(backupActionsProvider).create();

      expect(outcome, isA<BackupCreated>());
    });
  });
}
