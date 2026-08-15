import 'package:flutter/foundation.dart';

import '../../data/bangladesh_location_data.dart';
import '../../models/bangladesh_location.dart';

class NewPlotLocationController extends ChangeNotifier {
  // =========================================================
  // Selected Values
  // =========================================================

  String? division;
  String? district;
  String? upazila;
  String? union;
  String? mouza;

  // =========================================================
  // Selected IDs
  // =========================================================

  String? _divisionId;
  String? _districtId;
  String? _upazilaId;
  String? _unionId;

  String? get divisionId => _divisionId;

  String? get districtId => _districtId;

  String? get upazilaId => _upazilaId;

  String? get unionId => _unionId;

  // =========================================================
  // Loading
  // =========================================================

  bool _isLoading = true;
  String? _error;

  bool get isLoading => _isLoading;

  String? get error => _error;

  // =========================================================
  // Load
  // =========================================================

  Future<void> load() async {
    _isLoading = true;
    _error = null;

    notifyListeners();

    try {
      await BangladeshLocationData.load();

      _isLoading = false;
      _error = null;

      notifyListeners();
    } catch (_) {
      _isLoading = false;
      _error = 'প্রশাসনিক তথ্য লোড করা যায়নি।';

      notifyListeners();
    }
  }

  // =========================================================
  // Restore Existing Location
  // =========================================================

  void restore({
    String? divisionName,
    String? districtName,
    String? upazilaName,
    String? unionName,
    String? mouzaName,
  }) {
    _clearIds();

    division = divisionName;
    district = districtName;
    upazila = upazilaName;
    union = unionName;
    mouza = mouzaName;

    if (divisionName == null || divisionName.trim().isEmpty) {
      notifyListeners();
      return;
    }

    // =======================================================
    // Division
    // =======================================================

    BangladeshDivision? divisionItem;

    for (final item in BangladeshLocationData.divisions) {
      if (item.bnName == divisionName) {
        divisionItem = item;
        break;
      }
    }

    if (divisionItem == null) {
      notifyListeners();
      return;
    }

    _divisionId = divisionItem.id;

    // =======================================================
    // District
    // =======================================================

    if (districtName == null || districtName.trim().isEmpty) {
      notifyListeners();
      return;
    }

    BangladeshDistrict? districtItem;

    for (final item in BangladeshLocationData.districts(_divisionId!)) {
      if (item.bnName == districtName) {
        districtItem = item;
        break;
      }
    }

    if (districtItem == null) {
      notifyListeners();
      return;
    }

    _districtId = districtItem.id;

    // =======================================================
    // Upazila
    // =======================================================

    if (upazilaName == null || upazilaName.trim().isEmpty) {
      notifyListeners();
      return;
    }

    BangladeshUpazila? upazilaItem;

    for (final item in BangladeshLocationData.upazilas(_districtId!)) {
      if (item.bnName == upazilaName) {
        upazilaItem = item;
        break;
      }
    }

    if (upazilaItem == null) {
      notifyListeners();
      return;
    }

    _upazilaId = upazilaItem.id;

    // =======================================================
    // Union
    // =======================================================

    if (unionName == null || unionName.trim().isEmpty) {
      notifyListeners();
      return;
    }

    BangladeshUnion? unionItem;

    for (final item in BangladeshLocationData.unions(_upazilaId!)) {
      if (item.bnName == unionName) {
        unionItem = item;
        break;
      }
    }

    if (unionItem != null) {
      _unionId = unionItem.id;
    }

    notifyListeners();
  }

  // =========================================================
  // Division Changed
  // =========================================================

  void onDivisionChanged(String? value) {
    if (value == null) return;

    BangladeshDivision? selected;

    for (final item in BangladeshLocationData.divisions) {
      if (item.id == value) {
        selected = item;
        break;
      }
    }

    if (selected == null) return;

    _divisionId = selected.id;
    division = selected.bnName;

    _districtId = null;
    district = null;

    _upazilaId = null;
    upazila = null;

    _unionId = null;
    union = null;

    mouza = null;

    notifyListeners();
  }

  // =========================================================
  // District Changed
  // =========================================================

  void onDistrictChanged(String? value) {
    if (value == null || _divisionId == null) {
      return;
    }

    BangladeshDistrict? selected;

    for (final item in BangladeshLocationData.districts(_divisionId!)) {
      if (item.id == value) {
        selected = item;
        break;
      }
    }

    if (selected == null) return;

    _districtId = selected.id;
    district = selected.bnName;

    _upazilaId = null;
    upazila = null;

    _unionId = null;
    union = null;

    mouza = null;

    notifyListeners();
  }

  // =========================================================
  // Upazila Changed
  // =========================================================

  void onUpazilaChanged(String? value) {
    if (value == null || _districtId == null) {
      return;
    }

    BangladeshUpazila? selected;

    for (final item in BangladeshLocationData.upazilas(_districtId!)) {
      if (item.id == value) {
        selected = item;
        break;
      }
    }

    if (selected == null) return;

    _upazilaId = selected.id;
    upazila = selected.bnName;

    _unionId = null;
    union = null;

    mouza = null;

    notifyListeners();
  }

  // =========================================================
  // Union Changed
  // =========================================================

  void onUnionChanged(String? value) {
    if (value == null || _upazilaId == null) {
      return;
    }

    BangladeshUnion? selected;

    for (final item in BangladeshLocationData.unions(_upazilaId!)) {
      if (item.id == value) {
        selected = item;
        break;
      }
    }

    if (selected == null) return;

    _unionId = selected.id;
    union = selected.bnName;

    mouza = null;

    notifyListeners();
  }

  // =========================================================
  // Mouza Changed
  // =========================================================

  void onMouzaChanged(String? value) {
    mouza = value;
    notifyListeners();
  }

  // =========================================================
  // Clear
  // =========================================================

  void clear() {
    division = null;
    district = null;
    upazila = null;
    union = null;
    mouza = null;

    _clearIds();

    notifyListeners();
  }

  void _clearIds() {
    _divisionId = null;
    _districtId = null;
    _upazilaId = null;
    _unionId = null;
  }
}
