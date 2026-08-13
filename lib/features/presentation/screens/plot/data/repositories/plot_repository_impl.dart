import '../../domain/entities/plot.dart';
import '../../domain/repositories/plot_repository.dart';

class PlotRepositoryImpl implements PlotRepository {
  final List<Plot> _plots = [];

  // =========================================
  // Get
  // =========================================

  @override
  Future<List<Plot>> getPlots() async {
    return List.unmodifiable(_plots);
  }

  // =========================================
  // Add
  // =========================================

  @override
  Future<void> addPlot(Plot plot) async {
    final index = _plots.indexWhere((item) => item.id == plot.id);

    if (index != -1) {
      _plots[index] = plot;
      return;
    }

    _plots.insert(0, plot);
  }

  // =========================================
  // Update
  // =========================================

  @override
  Future<void> updatePlot(Plot plot) async {
    final index = _plots.indexWhere((item) => item.id == plot.id);

    if (index == -1) {
      _plots.insert(0, plot);
      return;
    }

    _plots[index] = plot;
  }

  // =========================================
  // Delete
  // =========================================

  @override
  Future<void> deletePlot(String id) async {
    _plots.removeWhere((item) => item.id == id);
  }
}
