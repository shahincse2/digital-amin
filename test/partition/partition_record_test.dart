import 'package:digital_amin/core/storage/preferences_provider.dart';
import 'package:digital_amin/features/presentation/screens/converter/models/land_unit.dart';
import 'package:digital_amin/features/presentation/screens/partition/data/partition_json.dart';
import 'package:digital_amin/features/presentation/screens/partition/models/partition_record.dart';
import 'package:digital_amin/features/presentation/screens/partition/models/partition_side.dart';
import 'package:digital_amin/features/presentation/screens/partition/providers/partition_history_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

PartitionRecord _record(String id, {double? fixed = 34}) => PartitionRecord(
  id: id,
  createdAt: DateTime.utc(2026, 12, 28),
  totalValue: 5.16,
  totalUnit: LandUnit.shotok,
  side: PartitionSide.length,
  fixedFeet: fixed,
  shares: const [
    PartitionShareInput(2, LandUnit.shotok),
    PartitionShareInput(1.5, LandUnit.katha),
  ],
);

void main() {
  test('JSON-এ লিখে পড়লে একই রেকর্ড ফেরে', () {
    final back = partitionFromJson(partitionToJson(_record('a')));

    expect(back.id, 'a');
    expect(back.totalValue, 5.16);
    expect(back.totalUnit, LandUnit.shotok);
    expect(back.side, PartitionSide.length);
    expect(back.fixedFeet, 34);
    expect(back.shares, hasLength(2));
    expect(back.shares[1].value, 1.5);
    expect(back.shares[1].unit, LandUnit.katha);
  });

  test('মাপ না দিলে fixedFeet null থাকে', () {
    final back = partitionFromJson(partitionToJson(_record('a', fixed: null)));

    expect(back.fixedFeet, isNull);
  });

  test('সেভ, একই id বদল, মোছা ও ফিরিয়ে আনা', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
    );
    addTearDown(container.dispose);
    final notifier = container.read(partitionHistoryProvider.notifier);

    await notifier.add(_record('a'));
    await notifier.add(_record('b'));
    await notifier.add(_record('a', fixed: 10));
    expect(container.read(partitionHistoryProvider), hasLength(2));

    await notifier.delete('b');
    expect(container.read(partitionHistoryProvider).single.id, 'a');

    await notifier.add(_record('b'));
    expect(container.read(partitionHistoryProvider), hasLength(2));

    // ফোনে সত্যিই সেভ হয়েছে কি না: নতুন container-এ পড়ে দেখি।
    final again = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
    );
    addTearDown(again.dispose);
    expect(again.read(partitionHistoryProvider), hasLength(2));
  });
}
