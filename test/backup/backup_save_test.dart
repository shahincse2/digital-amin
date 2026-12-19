import 'package:digital_amin/core/clock/clock_provider.dart';
import 'package:digital_amin/core/files/backup_file_saver.dart';
import 'package:digital_amin/core/storage/preferences_provider.dart';
import 'package:digital_amin/features/presentation/screens/backup/data/backup_codec.dart';
import 'package:digital_amin/features/presentation/screens/backup/providers/backup_providers.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/plot/domain/entities/plot.dart';
import 'package:digital_amin/features/presentation/screens/plot/presentation/providers/plot_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeSaver implements BackupFileSaver {
  _FakeSaver();

  String? fileName;
  String? content;

  @override
  Future<String> saveText({
    required String fileName,
    required String content,
  }) async {
    this.fileName = fileName;
    this.content = content;
    return 'Download/Digital Amin/$fileName';
  }
}

Future<ProviderContainer> _container(_FakeSaver saver) async {
  SharedPreferences.setMockInitialValues({});
  final preferences = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(preferences),
      clockProvider.overrideWithValue(() => DateTime(2026, 12, 18, 9)),
      backupFileSaverProvider.overrideWithValue(saver),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

Plot _plot() => Plot(
  id: 'p1',
  division: 'খুলনা',
  district: 'মেহেরপুর',
  upazila: 'গাংনী',
  union: 'আমঝুপি',
  mouza: 'আমঝুপি',
  jlNumber: '10',
  dagNumber: '12',
  ownerName: 'রহিম',
  shotok: 11.48,
  measurementMethod: MeasurementMethod.feet,
  createdAt: DateTime.utc(2026, 1, 5),
);

void main() {
  test('ফোনে সেভ: ফাইলের নাম ও লেখা যায়, পড়াও যায়', () async {
    final saver = _FakeSaver();
    final container = await _container(saver);
    await container.read(plotsProvider.notifier).save(_plot());

    final outcome = await container.read(backupActionsProvider).saveToDevice();

    expect(outcome, isA<BackupCreated>());
    expect(
      (outcome as BackupCreated).savedTo,
      'Download/Digital Amin/digital_amin_backup_2026-12-18.json',
    );
    expect(saver.fileName, 'digital_amin_backup_2026-12-18.json');
    expect(BackupCodec.decode(saver.content!).plots.single.id, 'p1');
  });

  test('কিছু না থাকলে BackupNothing', () async {
    final saver = _FakeSaver();
    final container = await _container(saver);

    final outcome = await container.read(backupActionsProvider).saveToDevice();

    expect(outcome, isA<BackupNothing>());
    expect(saver.fileName, isNull);
  });
}
