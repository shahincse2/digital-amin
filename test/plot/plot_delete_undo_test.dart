import 'package:digital_amin/core/storage/preferences_provider.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/plot/domain/entities/plot.dart';
import 'package:digital_amin/features/presentation/screens/plot/presentation/providers/plot_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Plot _plot(String id, int day) => Plot(
  id: id,
  division: 'খুলনা',
  district: 'মেহেরপুর',
  upazila: 'গাংনী',
  union: 'আমঝুপি',
  mouza: 'আমঝুপি',
  jlNumber: '10',
  dagNumber: '12',
  shotok: 1,
  measurementMethod: MeasurementMethod.feet,
  createdAt: DateTime(2026, 1, day),
);

void main() {
  test(
    'মোছার পর "ফিরিয়ে আনুন" (আবার সেভ) করলে প্লট আগের জায়গায় ফেরে',
    () async {
      SharedPreferences.setMockInitialValues({});
      final preferences = await SharedPreferences.getInstance();
      final container = ProviderContainer(
        overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
      );
      addTearDown(container.dispose);

      final notifier = container.read(plotsProvider.notifier);
      await notifier.save(_plot('old', 1));
      await notifier.save(_plot('mid', 2));
      await notifier.save(_plot('new', 3));
      final deleted = _plot('mid', 2);

      await notifier.delete('mid');
      expect((await container.read(plotsProvider.future)).map((p) => p.id), [
        'new',
        'old',
      ]);

      await notifier.save(deleted);
      expect((await container.read(plotsProvider.future)).map((p) => p.id), [
        'new',
        'mid',
        'old',
      ]);
    },
  );
}
