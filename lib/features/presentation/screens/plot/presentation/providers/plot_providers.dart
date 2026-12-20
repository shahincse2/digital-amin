import 'package:digital_amin/core/storage/json_list_store.dart';
import 'package:digital_amin/core/storage/preferences_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/plot_repository_impl.dart';
import '../../domain/entities/plot.dart';
import '../../domain/repositories/plot_repository.dart';
import 'plot_search_state.dart';

/// প্লট সেভ রাখার জায়গা (টেস্টে অন্য repository দিয়ে বদলানো যায়)।
final plotRepositoryProvider = Provider<PlotRepository>((ref) {
  return PlotRepositoryImpl(
    JsonListStore(ref.watch(sharedPreferencesProvider), 'plots_v1'),
  );
});

/// সব প্লট (নতুন আগে)। যোগ, বদল ও মোছা শুধু এখান দিয়েই হয়।
class PlotsNotifier extends AsyncNotifier<List<Plot>> {
  @override
  Future<List<Plot>> build() async {
    final plots = await ref.read(plotRepositoryProvider).getPlots();
    return _sorted(plots);
  }

  /// নতুন প্লট যোগ করে, বা একই id-র প্লট থাকলে বদলে দেয়।
  Future<void> save(Plot plot) async {
    final current = await future;
    final repository = ref.read(plotRepositoryProvider);

    final exists = current.any((item) => item.id == plot.id);
    if (exists) {
      await repository.updatePlot(plot);
    } else {
      await repository.addPlot(plot);
    }

    state = AsyncData(
      _sorted([
        for (final item in current)
          if (item.id != plot.id) item,
        plot,
      ]),
    );
  }

  Future<void> delete(String id) async {
    final current = await future;
    await ref.read(plotRepositoryProvider).deletePlot(id);
    state = AsyncData([
      for (final item in current)
        if (item.id != id) item,
    ]);
  }

  List<Plot> _sorted(List<Plot> plots) {
    return [...plots]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }
}

final plotsProvider = AsyncNotifierProvider<PlotsNotifier, List<Plot>>(
  PlotsNotifier.new,
);

/// সার্চ ঘর, চিপ ও ফিল্টারের অবস্থা।
class PlotSearchNotifier extends Notifier<PlotSearchState> {
  @override
  PlotSearchState build() => const PlotSearchState();

  void setQuery(String value) => state = state.copyWith(query: value);

  void clearQuery() => state = state.copyWith(query: '');

  void setField(PlotSearchField field) => state = state.copyWith(field: field);

  void setFilter(PlotFilter filter) => state = state.copyWith(filter: filter);
}

final plotSearchProvider =
    NotifierProvider<PlotSearchNotifier, PlotSearchState>(
      PlotSearchNotifier.new,
    );

/// সার্চ ও ফিল্টার প্রয়োগের পরের তালিকা।
final visiblePlotsProvider = Provider<List<Plot>>((ref) {
  final plots = ref.watch(plotsProvider).value ?? const <Plot>[];
  return PlotQuery.apply(plots, ref.watch(plotSearchProvider));
});

/// ফিল্টার বাটনের সংখ্যা।
final plotCountProvider = Provider.family<int, PlotFilter>((ref, filter) {
  final plots = ref.watch(plotsProvider).value ?? const <Plot>[];
  return PlotQuery.countOf(plots, filter);
});
