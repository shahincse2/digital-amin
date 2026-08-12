import '../entities/measurement_history.dart';

abstract class MeasurementHistoryRepository {
  Future<List<MeasurementHistory>> getHistory();

  Future<void> addHistory(
      MeasurementHistory history,
      );

  Future<void> toggleFavorite(
      String id,
      );
}