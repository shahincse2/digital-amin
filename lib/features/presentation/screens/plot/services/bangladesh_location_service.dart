import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/bangladesh_location.dart';

class BangladeshLocationService {
  const BangladeshLocationService._();

  static const String _divisionsPath = 'assets/data/bangladesh/divisions.json';

  static const String _districtsPath = 'assets/data/bangladesh/districts.json';

  static const String _upazilasPath = 'assets/data/bangladesh/upazilas.json';

  static const String _unionsPath = 'assets/data/bangladesh/unions.json';

  static Future<List<BangladeshDivision>> loadDivisions() async {
    final jsonString = await rootBundle.loadString(_divisionsPath);

    final List<dynamic> data = jsonDecode(jsonString);

    return data
        .map(
          (item) =>
              BangladeshDivision.fromJson(Map<String, dynamic>.from(item)),
        )
        .toList();
  }

  static Future<List<BangladeshDistrict>> loadDistricts() async {
    final jsonString = await rootBundle.loadString(_districtsPath);

    final List<dynamic> data = jsonDecode(jsonString);

    return data
        .map(
          (item) =>
              BangladeshDistrict.fromJson(Map<String, dynamic>.from(item)),
        )
        .toList();
  }

  static Future<List<BangladeshUpazila>> loadUpazilas() async {
    final jsonString = await rootBundle.loadString(_upazilasPath);

    final List<dynamic> data = jsonDecode(jsonString);

    return data
        .map(
          (item) => BangladeshUpazila.fromJson(Map<String, dynamic>.from(item)),
        )
        .toList();
  }

  static Future<List<BangladeshUnion>> loadUnions() async {
    final jsonString = await rootBundle.loadString(_unionsPath);

    final List<dynamic> data = jsonDecode(jsonString);

    return data
        .map(
          (item) => BangladeshUnion.fromJson(Map<String, dynamic>.from(item)),
        )
        .toList();
  }
}
