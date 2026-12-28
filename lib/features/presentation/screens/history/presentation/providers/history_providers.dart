import 'package:digital_amin/core/storage/json_list_store.dart';
import 'package:digital_amin/core/storage/preferences_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/measurement_history_repository_impl.dart';
import '../../domain/entities/measurement_history.dart';
import '../../domain/repositories/measurement_history_repository.dart';
import '../models/history_filter.dart';

/// ইতিহাস সেভ রাখার জায়গা (টেস্টে অন্য repository দিয়ে বদলানো যায়)।
final historyRepositoryProvider = Provider<MeasurementHistoryRepository>((ref) {
  return MeasurementHistoryRepositoryImpl(
    JsonListStore(
      ref.watch(sharedPreferencesProvider),
      'measurement_history_v1',
    ),
  );
});

/// সব হিসাবের ইতিহাস (নতুন আগে)।
class HistoryNotifier extends AsyncNotifier<List<MeasurementHistory>> {
  @override
  Future<List<MeasurementHistory>> build() async {
    final items = await ref.read(historyRepositoryProvider).getHistory();
    return _sorted(items);
  }

  /// নতুন হিসাব যোগ করে; একই id থাকলে পুরনোটা বদলে যায়।
  Future<void> add(MeasurementHistory history) async {
    final current = await future;
    await ref.read(historyRepositoryProvider).addHistory(history);

    state = AsyncData(
      _sorted([
        for (final item in current)
          if (item.id != history.id) item,
        history,
      ]),
    );
  }

  /// পছন্দের তারা চালু/বন্ধ করে।
  Future<void> toggleFavorite(String id) async {
    final current = await future;
    await ref.read(historyRepositoryProvider).toggleFavorite(id);

    state = AsyncData([
      for (final item in current)
        if (item.id == id)
          item.copyWith(isFavorite: !item.isFavorite)
        else
          item,
    ]);
  }

  /// প্লট সেভ হলে ওই হিসাবকে সেই দাগের সাথে "যুক্ত" করে। হিসাব না থাকলে কিছু করে না।
  Future<void> linkToPlot(String id, String dagNumber) async {
    final current = await future;
    final index = current.indexWhere((item) => item.id == id);
    if (index == -1) return;

    await add(current[index].copyWith(dagNumber: dagNumber));
  }

  /// প্লটের দাগ বদলালে পুরোনো দাগে যুক্ত হিসাবগুলো নতুন দাগে যুক্ত করে।
  Future<void> renameDag(String from, String to) async {
    if (from == to) return;
    final current = await future;
    for (final item in current) {
      if (item.dagNumber == from) await add(item.copyWith(dagNumber: to));
    }
  }

  /// প্লট মুছলে ওই দাগে যুক্ত হিসাবগুলোকে "যুক্ত নয়" করে; কোন কোন হিসাব বদলাল তার id ফেরত দেয়
  /// (প্লট ফিরিয়ে আনলে [linkMany] দিয়ে আবার যুক্ত করা যায়)।
  Future<List<String>> unlinkDag(String dag) async {
    final current = await future;
    final changed = <String>[];
    for (final item in current) {
      if (item.dagNumber != dag) continue;
      await add(item.copyWith(clearDagNumber: true));
      changed.add(item.id);
    }
    return changed;
  }

  /// [ids]-এর হিসাবগুলো আবার [dag]-এর সঙ্গে যুক্ত করে।
  Future<void> linkMany(List<String> ids, String dag) async {
    for (final id in ids) {
      await linkToPlot(id, dag);
    }
  }

  /// একটি হিসাব মোছে। ভুল হলে ফেরাতে মোছা হিসাবটা আবার [add] করুন।
  Future<void> delete(String id) async {
    final current = await future;
    await ref.read(historyRepositoryProvider).deleteHistory(id);

    state = AsyncData([
      for (final item in current)
        if (item.id != id) item,
    ]);
  }

  List<MeasurementHistory> _sorted(List<MeasurementHistory> items) {
    return [...items]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }
}

final historyProvider =
    AsyncNotifierProvider<HistoryNotifier, List<MeasurementHistory>>(
      HistoryNotifier.new,
    );

/// ইতিহাস স্ক্রিনের ফিল্টার (সব / যুক্ত / যুক্ত করা হয়নি)।
class HistoryFilterNotifier extends Notifier<HistoryFilter> {
  @override
  HistoryFilter build() => HistoryFilter.all;

  void select(HistoryFilter filter) => state = filter;
}

final historyFilterProvider =
    NotifierProvider<HistoryFilterNotifier, HistoryFilter>(
      HistoryFilterNotifier.new,
    );

List<MeasurementHistory> _items(Ref ref) =>
    ref.watch(historyProvider).value ?? const <MeasurementHistory>[];

/// ফিল্টার অনুযায়ী ইতিহাস।
final filteredHistoryProvider = Provider<List<MeasurementHistory>>((ref) {
  final items = _items(ref);

  return switch (ref.watch(historyFilterProvider)) {
    HistoryFilter.all => items,
    HistoryFilter.linked => items.where((item) => item.isLinked).toList(),
    HistoryFilter.notLinked => items.where((item) => !item.isLinked).toList(),
  };
});

/// পছন্দের তারা দেওয়া হিসাব।
final favoriteHistoryProvider = Provider<List<MeasurementHistory>>((ref) {
  return _items(ref).where((item) => item.isFavorite).toList();
});

/// সর্বশেষ ৫টি হিসাব (হোম স্ক্রিনের জন্য)।
final recentHistoryProvider = Provider<List<MeasurementHistory>>((ref) {
  return _items(ref).take(5).toList();
});
