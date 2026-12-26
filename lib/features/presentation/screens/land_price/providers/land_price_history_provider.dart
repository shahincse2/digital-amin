import 'package:digital_amin/core/storage/json_list_store.dart';
import 'package:digital_amin/core/storage/preferences_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/land_price_json.dart';
import '../models/land_price_record.dart';

final landPriceStoreProvider = Provider<JsonListStore>((ref) {
  return JsonListStore(
    ref.watch(sharedPreferencesProvider),
    'land_price_history_v1',
  );
});

/// সেভ করা মূল্যের হিসাব (নতুন আগে)।
class LandPriceHistoryNotifier extends Notifier<List<LandPriceRecord>> {
  @override
  List<LandPriceRecord> build() {
    final items = ref.read(landPriceStoreProvider).readAll(landPriceFromJson);
    return _sorted(items);
  }

  /// যোগ করে; একই id থাকলে পুরনোটা বদলে যায়। ফোনে লেখা হলে তবেই তালিকা বদলায়।
  Future<void> add(LandPriceRecord record) {
    return _commit([
      for (final item in state)
        if (item.id != record.id) item,
      record,
    ]);
  }

  /// মোছে। ভুল হলে মোছা রেকর্ডটা আবার [add] করুন।
  Future<void> delete(String id) {
    return _commit([
      for (final item in state)
        if (item.id != id) item,
    ]);
  }

  Future<void> _commit(List<LandPriceRecord> next) async {
    final sorted = _sorted(next);
    await ref.read(landPriceStoreProvider).writeAll(sorted, landPriceToJson);
    state = sorted;
  }

  List<LandPriceRecord> _sorted(List<LandPriceRecord> items) {
    return [...items]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }
}

final landPriceHistoryProvider =
    NotifierProvider<LandPriceHistoryNotifier, List<LandPriceRecord>>(
      LandPriceHistoryNotifier.new,
    );
