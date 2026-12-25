import 'dart:typed_data';

import 'dart:convert';

import 'package:digital_amin/core/clock/clock_provider.dart';
import 'package:digital_amin/core/files/backup_file_picker.dart';
import 'package:digital_amin/core/share/share_service.dart';
import 'package:digital_amin/core/storage/preferences_provider.dart';
import 'package:digital_amin/features/presentation/screens/backup/data/backup_codec.dart';
import 'package:digital_amin/features/presentation/screens/backup/providers/backup_providers.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/history/domain/entities/measurement_history.dart';
import 'package:digital_amin/features/presentation/screens/history/presentation/providers/history_providers.dart';
import 'package:digital_amin/features/presentation/screens/plot/domain/entities/plot.dart';
import 'package:digital_amin/features/presentation/screens/plot/presentation/providers/plot_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Plot _plot(String id, {String owner = 'রহিম'}) => Plot(
  id: id,
  division: 'খুলনা',
  district: 'মেহেরপুর',
  upazila: 'গাংনী',
  union: 'আমঝুপি',
  mouza: 'আমঝুপি',
  jlNumber: '10',
  dagNumber: '12',
  ownerName: owner,
  shotok: 11.48,
  measurementMethod: MeasurementMethod.feet,
  createdAt: DateTime.utc(2026, 1, 5),
);

MeasurementHistory _history(String id, {bool favorite = false}) =>
    MeasurementHistory(
      id: id,
      method: MeasurementMethod.guniya,
      createdAt: DateTime.utc(2026, 2),
      shotok: 5.5,
      isFavorite: favorite,
    );

class _FakeShare implements ShareService {
  String? fileName;
  String? content;

  @override
  Future<void> shareText(String text) async {}

  @override
  Future<void> shareFile({
    required String fileName,
    required String content,
    required String text,
  }) async {
    this.fileName = fileName;
    this.content = content;
  }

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

final _now = DateTime(2026, 12, 18, 9);

String _backup(List<Plot> plots, List<MeasurementHistory> history) =>
    BackupCodec.encode(plots: plots, history: history, now: _now);

Future<ProviderContainer> _container({
  String? pickedText,
  _FakeShare? share,
}) async {
  SharedPreferences.setMockInitialValues({});
  final preferences = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(preferences),
      clockProvider.overrideWithValue(() => _now),
      backupFilePickerProvider.overrideWithValue(_FakePicker(pickedText)),
      shareServiceProvider.overrideWithValue(share ?? _FakeShare()),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  group('BackupCodec', () {
    test('লিখে আবার পড়লে একই তথ্য ফেরে', () {
      final text = _backup(
        [_plot('p1'), _plot('p2', owner: 'করিম')],
        [_history('h1', favorite: true)],
      );

      final data = BackupCodec.decode(text);

      expect(data.plots.map((plot) => plot.id), ['p1', 'p2']);
      expect(data.plots[1].ownerName, 'করিম');
      expect(data.plots.first.shotok, 11.48);
      expect(data.history.single.isFavorite, isTrue);
      expect(data.skipped, 0);
    });

    test('ডিজিটাল আমিনের ফাইল না হলে notBackup', () {
      for (final text in ['hello', '{"a":1}', '[]', '{"app":"other"}']) {
        expect(
          () => BackupCodec.decode(text),
          throwsA(
            isA<BackupException>().having(
              (e) => e.problem,
              'problem',
              BackupProblem.notBackup,
            ),
          ),
          reason: text,
        );
      }
    });

    test('নতুন সংস্করণের ফাইল tooNew', () {
      final map =
          jsonDecode(_backup([_plot('p1')], [])) as Map<String, dynamic>;
      map['formatVersion'] = BackupCodec.formatVersion + 1;

      expect(
        () => BackupCodec.decode(jsonEncode(map)),
        throwsA(
          isA<BackupException>().having(
            (e) => e.problem,
            'problem',
            BackupProblem.tooNew,
          ),
        ),
      );
    });

    test('তথ্য বদলে গেলে (চেকসাম না মিললে) corrupt', () {
      final text = _backup([_plot('p1')], []).replaceAll('রহিম', 'রহীম');

      expect(
        () => BackupCodec.decode(text),
        throwsA(
          isA<BackupException>().having(
            (e) => e.problem,
            'problem',
            BackupProblem.corrupt,
          ),
        ),
      );
    });
  });

  group('BackupActions', () {
    test('কিছু না থাকলে BackupNothing', () async {
      final container = await _container();

      final outcome = await container.read(backupActionsProvider).create();

      expect(outcome, isA<BackupNothing>());
    });

    test('ব্যাকআপ ফাইলের নামে তারিখ থাকে ও ফাইল পড়া যায়', () async {
      final share = _FakeShare();
      final container = await _container(share: share);
      await container.read(plotsProvider.notifier).save(_plot('p1'));
      await container.read(historyProvider.notifier).add(_history('h1'));

      final outcome = await container.read(backupActionsProvider).create();

      expect(outcome, isA<BackupCreated>());
      expect(share.fileName, 'digital_amin_backup_2026-12-18.json');
      final data = BackupCodec.decode(share.content!);
      expect(data.plots.single.id, 'p1');
      expect(data.history.single.id, 'h1');
    });

    test('ফিরিয়ে আনলে যোগ হয়, আগের কিছু মোছে না', () async {
      final text = _backup([_plot('p2')], [_history('h2')]);
      final container = await _container(pickedText: text);
      await container.read(plotsProvider.notifier).save(_plot('p1'));

      final outcome = await container.read(backupActionsProvider).restore();

      expect(outcome, isA<RestoreDone>());
      final plots = await container.read(plotsProvider.future);
      expect(plots.map((plot) => plot.id), containsAll(['p1', 'p2']));
      final history = await container.read(historyProvider.future);
      expect(history.single.id, 'h2');
    });

    test('একই id থাকলে ফাইলের তথ্য বসে, কপি হয় না', () async {
      final text = _backup([_plot('p1', owner: 'নতুন নাম')], []);
      final container = await _container(pickedText: text);
      await container.read(plotsProvider.notifier).save(_plot('p1'));

      await container.read(backupActionsProvider).restore();

      final plots = await container.read(plotsProvider.future);
      expect(plots, hasLength(1));
      expect(plots.single.ownerName, 'নতুন নাম');
    });

    test('ফাইল না বাছলে RestoreCancelled, কিছু বদলায় না', () async {
      final container = await _container();
      await container.read(plotsProvider.notifier).save(_plot('p1'));

      final outcome = await container.read(backupActionsProvider).restore();

      expect(outcome, isA<RestoreCancelled>());
      expect(await container.read(plotsProvider.future), hasLength(1));
    });

    test('কপি-পেস্ট: লেখা কপি করে অন্য জায়গায় ফিরিয়ে আনা যায়', () async {
      final source = await _container();
      await source.read(plotsProvider.notifier).save(_plot('p1'));
      await source.read(historyProvider.notifier).add(_history('h1'));
      final backup = await source.read(backupActionsProvider).backupText();
      expect(backup, isNotNull);
      expect(backup!.plots, 1);
      expect(backup.history, 1);

      final target = await _container();
      final outcome = await target
          .read(backupActionsProvider)
          .restoreFromText('  ${backup.text}\n');

      expect(outcome, isA<RestoreDone>());
      expect((await target.read(plotsProvider.future)).single.id, 'p1');
      expect((await target.read(historyProvider.future)).single.id, 'h1');
    });

    test('কিছু না থাকলে কপির লেখা null', () async {
      final container = await _container();

      expect(await container.read(backupActionsProvider).backupText(), isNull);
    });

    test('ভুল লেখা পেস্ট করলে RestoreInvalid', () async {
      final container = await _container();

      final outcome = await container
          .read(backupActionsProvider)
          .restoreFromText('hello');

      expect(outcome, isA<RestoreInvalid>());
    });

    test('ভুল ফাইলে RestoreInvalid, কিছু বদলায় না', () async {
      final container = await _container(pickedText: 'not a backup');
      await container.read(plotsProvider.notifier).save(_plot('p1'));

      final outcome = await container.read(backupActionsProvider).restore();

      expect(outcome, isA<RestoreInvalid>());
      expect(await container.read(plotsProvider.future), hasLength(1));
    });
  });

  test('ফাইলের নামে মাস ও দিন দুই অঙ্কে', () {
    expect(
      BackupActions.fileName(DateTime(2026, 3, 5)),
      'digital_amin_backup_2026-03-05.json',
    );
  });
}
