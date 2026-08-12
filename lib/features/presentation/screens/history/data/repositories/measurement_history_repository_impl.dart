import 'package:flutter/foundation.dart';

import '../../../calculator/models/measurement_input.dart';
import '../../../calculator/models/measurement_method.dart';
import '../../domain/entities/measurement_history.dart';
import '../../domain/repositories/measurement_history_repository.dart';

class MeasurementHistoryRepositoryImpl
    implements MeasurementHistoryRepository {
  final List<MeasurementHistory> _history = [
    MeasurementHistory(
      id: '1',
      method: MeasurementMethod.feet,
      createdAt: DateTime.now().subtract(
        const Duration(minutes: 5),
      ),
      shotok: 4.591,
      isFavorite: false,
      lengthInputs: const [],
      widthInputs: const [],
      dagNumber: '145',
    ),

    MeasurementHistory(
      id: '2',
      method: MeasurementMethod.guniya,
      createdAt: DateTime.now().subtract(
        const Duration(minutes: 9),
      ),
      shotok: 2.484,
      isFavorite: false,
      lengthInputs: const [],
      widthInputs: const [],
    ),

    MeasurementHistory(
      id: '3',
      method: MeasurementMethod.nol,
      createdAt: DateTime.now().subtract(
        const Duration(minutes: 11),
      ),
      shotok: 14.963,
      isFavorite: true,
      lengthInputs: const [],
      widthInputs: const [],
    ),
  ];

  @override
  Future<List<MeasurementHistory>> getHistory() async {
    return List.unmodifiable(_history);
  }

  @override
  Future<void> addHistory(
      MeasurementHistory history,
      ) async {
    _history.insert(0, history);

    debugPrint(
      'History added: ${history.id}',
    );
  }

  @override
  Future<void> toggleFavorite(
      String id,
      ) async {
    final index = _history.indexWhere(
          (item) => item.id == id,
    );

    if (index == -1) {
      return;
    }

    final item = _history[index];

    _history[index] = item.copyWith(
      isFavorite: !item.isFavorite,
    );
  }
}