import '../entities/plot.dart';

abstract class PlotRepository {
  Future<List<Plot>> getPlots();

  Future<void> addPlot(Plot plot);

  Future<void> updatePlot(Plot plot);

  Future<void> deletePlot(String id);
}
