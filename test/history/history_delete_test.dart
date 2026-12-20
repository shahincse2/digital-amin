import 'package:digital_amin/core/constants/land_unit_system.dart';
import 'package:digital_amin/core/storage/preferences_provider.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_measurement_section.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/history/domain/entities/measurement_history.dart';
import 'package:digital_amin/features/presentation/screens/history/presentation/models/history_breakdown.dart';
import 'package:digital_amin/features/presentation/screens/history/presentation/providers/history_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/measurement_builders.dart';

MeasurementHistory _item(
  String id,
  int day, {
  LandMeasurementSection? section,
}) => MeasurementHistory(
  id: id,
  method: MeasurementMethod.feet,
  createdAt: DateTime(2026, 1, day),
  shotok: 5,
  isFavorite: false,
  measurementSection: section,
);

void main() {
  group('হিসাব মোছা', () {
    late ProviderContainer container;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final preferences = await SharedPreferences.getInstance();
      container = ProviderContainer(
        overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
      );
      addTearDown(container.dispose);
    });

    Future<List<String>> ids() async => [
      for (final item in await container.read(historyProvider.future)) item.id,
    ];

    test('মুছলে তালিকা থেকে যায়, বাকিগুলো থাকে', () async {
      final notifier = container.read(historyProvider.notifier);
      await notifier.add(_item('a', 1));
      await notifier.add(_item('b', 2));
      await notifier.add(_item('c', 3));

      await notifier.delete('b');

      expect(await ids(), ['c', 'a']);
    });

    test('ফোনে সেভও মোছে (নতুন করে পড়লেও নেই)', () async {
      final notifier = container.read(historyProvider.notifier);
      await notifier.add(_item('a', 1));
      await notifier.add(_item('b', 2));
      await notifier.delete('a');

      final repository = container.read(historyRepositoryProvider);

      expect((await repository.getHistory()).map((item) => item.id), ['b']);
    });

    test('"ফিরিয়ে আনুন" (আবার add) করলে আগের জায়গায় ফেরে', () async {
      final notifier = container.read(historyProvider.notifier);
      await notifier.add(_item('a', 1));
      final middle = _item('b', 2);
      await notifier.add(middle);
      await notifier.add(_item('c', 3));

      await notifier.delete('b');
      await notifier.add(middle);

      expect(await ids(), ['c', 'b', 'a']);
    });

    test('না থাকা id মুছলে কিছু হয় না', () async {
      final notifier = container.read(historyProvider.notifier);
      await notifier.add(_item('a', 1));

      await notifier.delete('nope');

      expect(await ids(), ['a']);
    });
  });

  group('HistoryBreakdown', () {
    test('সেভ করা মাপ থেকে অংশ ও মোট ফল বের হয়', () {
      final section = LandMeasurementSection(
        parts: [
          shape(LandShape.rectangle, ['68', '32']), // 2176
          shape(LandShape.square, ['10']), // 100
        ],
      );

      final breakdown = HistoryBreakdown.of(
        _item('a', 1, section: section),
        LandUnitSystem.standard,
      );

      expect(breakdown.hasParts, isTrue);
      expect(breakdown.areas, [2176, 100]);
      expect(breakdown.result.squareFeet, 2276);
      expect(breakdown.result.shotok, closeTo(2276 / 435.6, 0.0001));
    });

    test('মাপ না থাকলে সেভ করা শতক থেকে ফল দেয়', () {
      final breakdown = HistoryBreakdown.of(
        _item('a', 1),
        LandUnitSystem.standard,
      );

      expect(breakdown.hasParts, isFalse);
      expect(breakdown.result.shotok, 5);
      expect(breakdown.result.squareFeet, closeTo(2178, 0.001));
    });

    test('মাপ পড়া না গেলে (ফাঁকা ঘর) সেভ করা শতক থেকে ফল দেয়', () {
      final section = LandMeasurementSection(
        parts: [
          shape(LandShape.rectangle, ['68', '']),
        ],
      );

      final breakdown = HistoryBreakdown.of(
        _item('a', 1, section: section),
        LandUnitSystem.standard,
      );

      expect(breakdown.hasParts, isFalse);
      expect(breakdown.result.shotok, 5);
    });
  });
}
