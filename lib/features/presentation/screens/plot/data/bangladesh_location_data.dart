import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/bangladesh_location.dart';

class BangladeshLocationData {
  BangladeshLocationData._();

  static List<BangladeshDivision> _divisions = [];
  static List<BangladeshDistrict> _districts = [];
  static List<BangladeshUpazila> _upazilas = [];
  static List<BangladeshUnion> _unions = [];

  static bool _loaded = false;

  // =========================================================
  // Load
  // =========================================================

  static Future<void> load() async {
    if (_loaded) {
      return;
    }

    try {
      final results = await Future.wait([
        rootBundle.loadString(
          'assets/data/bangladesh/divisions.json',
        ),
        rootBundle.loadString(
          'assets/data/bangladesh/districts.json',
        ),
        rootBundle.loadString(
          'assets/data/bangladesh/upazilas.json',
        ),
        rootBundle.loadString(
          'assets/data/bangladesh/unions.json',
        ),
      ]);

      _divisions = _decode(results[0])
          .map(BangladeshDivision.fromJson)
          .toList();

      _districts = _decode(results[1])
          .map(BangladeshDistrict.fromJson)
          .toList();

      _upazilas = _decode(results[2])
          .map(BangladeshUpazila.fromJson)
          .toList();

      _unions = _decode(results[3])
          .map(BangladeshUnion.fromJson)
          .toList();

      _loaded = true;
    } catch (e) {
      _loaded = false;

      throw Exception(
        'Could not load administrative data: $e',
      );
    }
  }

  // =========================================================
  // Decode
  // =========================================================

  static List<Map<String, dynamic>> _decode(String source) {
    final decoded = jsonDecode(source);

    if (decoded is! List) {
      throw const FormatException(
        'JSON data must be a List.',
      );
    }

    return decoded
        .map<Map<String, dynamic>>(
          (item) => Map<String, dynamic>.from(item as Map<dynamic, dynamic>),
    )
        .toList();
  }

  // =========================================================
  // Divisions
  // =========================================================

  static List<BangladeshDivision> get divisions {
    return List.unmodifiable(_divisions);
  }

  // =========================================================
  // Districts
  // =========================================================

  static List<BangladeshDistrict> districts(String divisionId,) {
    return _districts
        .where(
          (item) => item.divisionId == divisionId,
    )
        .toList();
  }

  // =========================================================
  // Upazilas
  // =========================================================

  static List<BangladeshUpazila> upazilas(String districtId,) {
    return _upazilas
        .where(
          (item) => item.districtId == districtId,
    )
        .toList();
  }

  // =========================================================
  // Unions
  // =========================================================

  static List<BangladeshUnion> unions(String upazilaId,) {
    return _unions
        .where(
          (item) => item.upazillaId == upazilaId,
    )
        .toList();
  }

  // =========================================================
  // Reset
  // =========================================================

  static void reset() {
    _divisions = [];
    _districts = [];
    _upazilas = [];
    _unions = [];

    _loaded = false;
  }
}