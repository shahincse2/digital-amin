import 'dart:convert';

import 'package:flutter/services.dart';

class BangladeshLocationData {
  BangladeshLocationData._();

  static List<Map<String, dynamic>> _divisions = [];
  static List<Map<String, dynamic>> _districts = [];
  static List<Map<String, dynamic>> _upazilas = [];
  static List<Map<String, dynamic>> _unions = [];

  static bool _loaded = false;

  // =========================================
  // Load
  // =========================================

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

      _divisions = _decode(results[0]);
      _districts = _decode(results[1]);
      _upazilas = _decode(results[2]);
      _unions = _decode(results[3]);

      _loaded = true;
    } catch (e) {
      throw Exception(
        'প্রশাসনিক তথ্য লোড করা যায়নি: $e',
      );
    }
  }

  // =========================================
  // Decode
  // =========================================

  static List<Map<String, dynamic>> _decode(String source,) {
    final decoded = jsonDecode(source);

    if (decoded is! List) {
      throw const FormatException(
        'JSON data must be a List.',
      );
    }

    return decoded
        .map<Map<String, dynamic>>(
          (item) => Map<String, dynamic>.from(item),
    )
        .toList();
  }

  // =========================================
  // Divisions
  // =========================================

  static List<Map<String, dynamic>> get divisions {
    return List.unmodifiable(_divisions);
  }

  // =========================================
  // Districts
  // =========================================

  static List<Map<String, dynamic>> districts(String divisionId,) {
    return _districts
        .where(
          (item) =>
      item['division_id'].toString() ==
          divisionId,
    )
        .toList();
  }

  // =========================================
  // Upazilas
  // =========================================

  static List<Map<String, dynamic>> upazilas(String districtId,) {
    return _upazilas
        .where(
          (item) =>
      item['district_id'].toString() ==
          districtId,
    )
        .toList();
  }

  // =========================================
  // Unions
  // =========================================

  static List<Map<String, dynamic>> unions(String upazilaId,) {
    return _unions
        .where(
          (item) =>
      item['upazilla_id'].toString() ==
          upazilaId,
    )
        .toList();
  }
}