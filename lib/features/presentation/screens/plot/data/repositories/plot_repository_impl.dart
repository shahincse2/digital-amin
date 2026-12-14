import 'package:digital_amin/core/storage/json_list_store.dart';

import '../../domain/entities/plot.dart';
import '../../domain/repositories/plot_repository.dart';
import '../plot_json.dart';

/// প্লটের তালিকা ফোনে সেভ রাখে। নতুন প্লট তালিকার শুরুতে থাকে।
class PlotRepositoryImpl implements PlotRepository {
  PlotRepositoryImpl(this._store);

  final JsonListStore _store;

  List<Plot>? _cache;

  List<Plot> get _plots => _cache ??= _store.readAll(plotFromJson);

  Future<void> _save() => _store.writeAll(_plots, plotToJson);

  @override
  Future<List<Plot>> getPlots() async => List.unmodifiable(_plots);

  @override
  Future<void> addPlot(Plot plot) => _upsert(plot);

  @override
  Future<void> updatePlot(Plot plot) => _upsert(plot);

  @override
  Future<void> deletePlot(String id) async {
    _plots.removeWhere((item) => item.id == id);
    await _save();
  }

  Future<void> _upsert(Plot plot) async {
    final index = _plots.indexWhere((item) => item.id == plot.id);
    if (index == -1) {
      _plots.insert(0, plot);
    } else {
      _plots[index] = plot;
    }
    await _save();
  }
}
