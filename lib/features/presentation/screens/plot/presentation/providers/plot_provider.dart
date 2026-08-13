import 'package:flutter/foundation.dart';

import '../../domain/entities/plot.dart';
import '../../domain/repositories/plot_repository.dart';

enum PlotFilter { all, verified, incomplete }

class PlotProvider extends ChangeNotifier {
  PlotProvider({required PlotRepository repository}) : _repository = repository;

  final PlotRepository _repository;

  List<Plot> _plots = [];

  bool _isLoading = false;

  String _searchQuery = '';

  PlotFilter _selectedFilter = PlotFilter.all;

  // =========================================
  // Getters
  // =========================================

  List<Plot> get plots => List.unmodifiable(_plots);

  bool get isLoading => _isLoading;

  String get searchQuery => _searchQuery;

  PlotFilter get selectedFilter => _selectedFilter;

  // =========================================
  // Filtered Plots
  // =========================================

  List<Plot> get filteredPlots {
    List<Plot> result = [..._plots];

    final query = _searchQuery.trim().toLowerCase();

    if (query.isNotEmpty) {
      result = result.where((plot) {
        return plot.dagNumber.toLowerCase().contains(query) ||
            plot.mouza.toLowerCase().contains(query) ||
            (plot.ownerName ?? '').toLowerCase().contains(query) ||
            (plot.khatianNumber ?? '').toLowerCase().contains(query);
      }).toList();
    }

    switch (_selectedFilter) {
      case PlotFilter.all:
        break;

      case PlotFilter.verified:
        result = result.where(_isVerified).toList();
        break;

      case PlotFilter.incomplete:
        result = result.where((plot) => !_isVerified(plot)).toList();
        break;
    }

    result.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return result;
  }

  // =========================================
  // Verified
  // =========================================

  bool _isVerified(Plot plot) {
    return plot.calculationResult != null &&
        plot.division.trim().isNotEmpty &&
        plot.district.trim().isNotEmpty &&
        plot.upazila.trim().isNotEmpty &&
        plot.union.trim().isNotEmpty &&
        plot.mouza.trim().isNotEmpty &&
        plot.jlNumber.trim().isNotEmpty &&
        plot.dagNumber.trim().isNotEmpty;
  }

  // =========================================
  // Load
  // =========================================

  Future<void> loadPlots() async {
    _isLoading = true;
    notifyListeners();

    try {
      final plots = await _repository.getPlots();

      // IMPORTANT:
      // Repository থেকে আসা list-কে সরাসরি assign করা যাবে না।
      // নতুন mutable List তৈরি করতে হবে।
      _plots = List<Plot>.from(plots);

      _plots.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // =========================================
  // Add
  // =========================================

  Future<void> addPlot(Plot plot) async {
    await _repository.addPlot(plot);

    // Existing _plots-ই mutable।
    _plots.removeWhere((item) => item.id == plot.id);

    _plots.insert(0, plot);

    notifyListeners();
  }

  // =========================================
  // Update
  // =========================================

  Future<void> updatePlot(Plot plot) async {
    await _repository.updatePlot(plot);

    final index = _plots.indexWhere((item) => item.id == plot.id);

    if (index == -1) {
      _plots.insert(0, plot);
    } else {
      _plots[index] = plot;
    }

    _plots.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    notifyListeners();
  }

  // =========================================
  // Delete
  // =========================================

  Future<void> deletePlot(String id) async {
    await _repository.deletePlot(id);

    _plots.removeWhere((item) => item.id == id);

    notifyListeners();
  }

  // =========================================
  // Search
  // =========================================

  void search(String value) {
    _searchQuery = value;
    notifyListeners();
  }

  // =========================================
  // Filter
  // =========================================

  void changeFilter(PlotFilter filter) {
    if (_selectedFilter == filter) {
      return;
    }

    _selectedFilter = filter;
    notifyListeners();
  }

  // =========================================
  // Clear Search
  // =========================================

  void clearSearch() {
    if (_searchQuery.isEmpty) {
      return;
    }

    _searchQuery = '';
    notifyListeners();
  }
}
