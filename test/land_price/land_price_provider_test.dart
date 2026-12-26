import 'package:digital_amin/core/clock/clock_provider.dart';
import 'package:digital_amin/core/storage/preferences_provider.dart';
import 'package:digital_amin/features/presentation/screens/converter/models/land_unit.dart';
import 'package:digital_amin/features/presentation/screens/land_price/models/land_price_record.dart';
import 'package:digital_amin/features/presentation/screens/land_price/providers/land_price_history_provider.dart';
import 'package:digital_amin/features/presentation/screens/land_price/providers/land_price_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<ProviderContainer> _container() async {
  final preferences = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(preferences),
      clockProvider.overrideWithValue(() => DateTime(2026, 12, 26, 10)),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

LandPriceRecord _record(String id, int day) => LandPriceRecord(
  id: id,
  createdAt: DateTime(2026, 12, day),
  price: 500000,
  priceUnit: LandUnit.shotok,
  amount: 10,
  amountUnit: LandUnit.katha,
  total: 8264462.8,
);

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('জমির মূল্যের হিসাব (provider)', () {
    test('দাম ও পরিমাণ দুটোই থাকলে ফল আসে', () async {
      final container = await _container();
      final notifier = container.read(landPriceProvider.notifier)
        ..updatePrice('500000')
        ..selectAmountUnit(LandUnit.katha);
      expect(container.read(landPriceProvider).result, isNull);

      notifier.updateAmount('10');
      final result = container.read(landPriceProvider).result;
      expect(result?.total, closeTo(500000 / 435.6 * 7200, 1e-3));
    });

    test('এক ঘর খালি থাকলে ফলও নেই, ভুলও নেই', () async {
      final container = await _container();
      container.read(landPriceProvider.notifier).updatePrice('500000');

      final state = container.read(landPriceProvider);
      expect(state.result, isNull);
      expect(state.error, isNull);
    });

    test('দামের একক বদলালে ফল নতুন করে হয়', () async {
      final container = await _container();
      container.read(landPriceProvider.notifier)
        ..updatePrice('1440000')
        ..updateAmount('1')
        ..selectAmountUnit(LandUnit.katha)
        ..selectPriceUnit(LandUnit.bigha);

      expect(
        container.read(landPriceProvider).result?.total,
        closeTo(72000, 1e-6),
      );
    });

    test('সেভ করলে ইতিহাসে যায় এবং বদলালে আবার সেভযোগ্য হয়', () async {
      final container = await _container();
      final notifier = container.read(landPriceProvider.notifier)
        ..updatePrice('500000')
        ..updateAmount('2');

      expect(await notifier.save(), isTrue);
      expect(container.read(landPriceProvider).isSaved, isTrue);

      final saved = container.read(landPriceHistoryProvider);
      expect(saved, hasLength(1));
      expect(saved.single.price, 500000);
      expect(saved.single.createdAt, DateTime(2026, 12, 26, 10));

      notifier.updateAmount('3');
      expect(container.read(landPriceProvider).isSaved, isFalse);
    });

    test('ফল না থাকলে সেভ হয় না', () async {
      final container = await _container();
      final notifier = container.read(landPriceProvider.notifier)
        ..updatePrice('500000');

      expect(await notifier.save(), isFalse);
      expect(container.read(landPriceHistoryProvider), isEmpty);
    });
  });

  group('সেভ করা মূল্যের ইতিহাস', () {
    test('নতুন আগে সাজানো এবং ফোনে থেকে যায়', () async {
      final container = await _container();
      final notifier = container.read(landPriceHistoryProvider.notifier);
      await notifier.add(_record('a', 1));
      await notifier.add(_record('b', 2));

      expect(
        [for (final r in container.read(landPriceHistoryProvider)) r.id],
        ['b', 'a'],
      );

      final reopened = await _container();
      final items = reopened.read(landPriceHistoryProvider);
      expect([for (final r in items) r.id], ['b', 'a']);
      expect(items.first.amountUnit, LandUnit.katha);
      expect(items.first.total, closeTo(8264462.8, 1e-6));
    });

    test('মুছে আবার ফিরিয়ে আনা যায়', () async {
      final container = await _container();
      final notifier = container.read(landPriceHistoryProvider.notifier);
      final record = _record('a', 1);
      await notifier.add(record);

      await notifier.delete('a');
      expect(container.read(landPriceHistoryProvider), isEmpty);

      await notifier.add(record);
      expect(container.read(landPriceHistoryProvider), hasLength(1));
    });
  });
}
