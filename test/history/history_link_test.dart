import 'package:digital_amin/core/storage/preferences_provider.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/history/domain/entities/measurement_history.dart';
import 'package:digital_amin/features/presentation/screens/history/presentation/models/history_filter.dart';
import 'package:digital_amin/features/presentation/screens/history/presentation/providers/history_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

MeasurementHistory _item(String id, int day) => MeasurementHistory(
  id: id,
  method: MeasurementMethod.feet,
  createdAt: DateTime(2026, 1, day),
  shotok: 5,
  isFavorite: false,
);

void main() {
  late ProviderContainer container;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
    );
    addTearDown(container.dispose);
  });

  test('প্লট সেভের পর হিসাব "যুক্ত" হয়, বাকিগুলো হয় না', () async {
    final notifier = container.read(historyProvider.notifier);
    await notifier.add(_item('a', 1));
    await notifier.add(_item('b', 2));

    await notifier.linkToPlot('a', '85/2');

    final items = await container.read(historyProvider.future);
    expect(items.firstWhere((item) => item.id == 'a').dagNumber, '85/2');
    expect(items.firstWhere((item) => item.id == 'b').isLinked, isFalse);

    container.read(historyFilterProvider.notifier).select(HistoryFilter.linked);
    expect(container.read(filteredHistoryProvider).single.id, 'a');
  });

  test('ফোনে সেভও হয় আর না থাকা হিসাবে কিছু করে না', () async {
    final notifier = container.read(historyProvider.notifier);
    await notifier.add(_item('a', 1));
    await notifier.linkToPlot('a', '5');
    await notifier.linkToPlot('missing', '9');

    final saved = await container.read(historyRepositoryProvider).getHistory();
    expect(saved, hasLength(1));
    expect(saved.single.dagNumber, '5');
  });
}
