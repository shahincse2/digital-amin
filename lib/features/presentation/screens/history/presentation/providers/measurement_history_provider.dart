import 'package:flutter/foundation.dart';

import '../../domain/entities/measurement_history.dart';
import '../../domain/repositories/measurement_history_repository.dart';
import '../models/history_filter.dart';

class MeasurementHistoryProvider extends ChangeNotifier {
  MeasurementHistoryProvider({
    required MeasurementHistoryRepository repository,
  }) : _repository = repository;

  final MeasurementHistoryRepository _repository;

  List<MeasurementHistory> _history = [];

  HistoryFilter _selectedFilter = HistoryFilter.all;

  bool _isLoading = false;

  // =========================================
  // Getters
  // =========================================

  List<MeasurementHistory> get history => _history;

  HistoryFilter get selectedFilter => _selectedFilter;

  bool get isLoading => _isLoading;

  // =========================================
  // Favorite History
  // =========================================

  List<MeasurementHistory> get favoriteHistory {
    return _history
        .where((item) => item.isFavorite)
        .toList();
  }

  // =========================================
  // Recent History
  // =========================================

  List<MeasurementHistory> get recentHistory {
    final recent = [..._history];

    recent.sort(
          (a, b) => b.createdAt.compareTo(a.createdAt),
    );

    return recent.take(5).toList();
  }

  // =========================================
  // Filtered History
  // =========================================

  List<MeasurementHistory> get filteredHistory {
    switch (_selectedFilter) {
      case HistoryFilter.all:
        return _history;

      case HistoryFilter.linked:
        return _history
            .where((item) => item.isLinked)
            .toList();

      case HistoryFilter.notLinked:
        return _history
            .where((item) => !item.isLinked)
            .toList();
    }
  }

  // =========================================
  // Load History
  // =========================================

  Future<void> loadHistory() async {
    _isLoading = true;
    notifyListeners();

    try {
      _history = await _repository.getHistory();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // =========================================
  // Add History
  // =========================================

  Future<void> addHistory(
      MeasurementHistory history,
      ) async {
    await _repository.addHistory(history);

    _history = await _repository.getHistory();

    notifyListeners();
  }

  // =========================================
  // Change Filter
  // =========================================

  void changeFilter(
      HistoryFilter filter,
      ) {
    if (_selectedFilter == filter) {
      return;
    }

    _selectedFilter = filter;

    notifyListeners();
  }

  // =========================================
  // Toggle Favorite
  // =========================================

  Future<void> toggleFavorite(
      String id,
      ) async {
    await _repository.toggleFavorite(id);

    _history = _history.map((item) {
      if (item.id != id) {
        return item;
      }

      return item.copyWith(
        isFavorite: !item.isFavorite,
      );
    }).toList();

    notifyListeners();
  }
}