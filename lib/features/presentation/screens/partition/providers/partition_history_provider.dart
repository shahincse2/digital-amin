import 'package:digital_amin/core/storage/json_list_store.dart';
import 'package:digital_amin/core/storage/preferences_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/partition_json.dart';
import '../models/partition_record.dart';

final partitionStoreProvider = Provider<JsonListStore>((ref) {
  return JsonListStore(
    ref.watch(sharedPreferencesProvider),
    'partition_history_v1',
  );
});

/// সেভ করা বাটোয়ারা (নতুন আগে)।
class PartitionHistoryNotifier extends Notifier<List<PartitionRecord>> {
  @override
  List<PartitionRecord> build() {
    final items = ref.read(partitionStoreProvider).readAll(partitionFromJson);
    return _sorted(items);
  }

  /// যোগ করে; একই id থাকলে পুরনোটা বদলে যায়।
  Future<void> add(PartitionRecord record) {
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

  Future<void> _commit(List<PartitionRecord> next) async {
    final sorted = _sorted(next);
    await ref.read(partitionStoreProvider).writeAll(sorted, partitionToJson);
    state = sorted;
  }

  List<PartitionRecord> _sorted(List<PartitionRecord> items) {
    return [...items]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }
}

final partitionHistoryProvider =
    NotifierProvider<PartitionHistoryNotifier, List<PartitionRecord>>(
      PartitionHistoryNotifier.new,
    );
