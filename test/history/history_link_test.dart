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

  test(
    'দাগ বদলালে যুক্ত হিসাব নতুন দাগে যায়, অন্য দাগেরটা বদলায় না',
    () async {
      final notifier = container.read(historyProvider.notifier);
      await notifier.add(_item('a', 1));
      await notifier.add(_item('b', 2));
      await notifier.linkToPlot('a', '5');
      await notifier.linkToPlot('b', '9');

      await notifier.renameDag('5', '6');

      final items = await container.read(historyProvider.future);
      expect(items.firstWhere((item) => item.id == 'a').dagNumber, '6');
      expect(items.firstWhere((item) => item.id == 'b').dagNumber, '9');
    },
  );

  test(
    'প্লট মুছলে ওই দাগের হিসাব "যুক্ত নয়" হয়; ফিরিয়ে আনলে আবার যুক্ত',
    () async {
      final notifier = container.read(historyProvider.notifier);
      await notifier.add(_item('a', 1));
      await notifier.add(_item('b', 2));
      await notifier.linkToPlot('a', '5');
      await notifier.linkToPlot('b', '9');

      final changed = await notifier.unlinkDag('5');

      expect(changed, ['a']);
      var items = await container.read(historyProvider.future);
      expect(items.firstWhere((item) => item.id == 'a').isLinked, isFalse);
      expect(items.firstWhere((item) => item.id == 'b').dagNumber, '9');

      await notifier.linkMany(changed, '5');

      items = await container.read(historyProvider.future);
      expect(items.firstWhere((item) => item.id == 'a').dagNumber, '5');
    },
  );
}
