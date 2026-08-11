import 'package:flutter/material.dart';

import '../models/conversion_result.dart';
import '../models/land_unit.dart';
import '../services/land_converter_service.dart';

class UnitConverterProvider extends ChangeNotifier {
  UnitConverterProvider({
    LandConverterService? service,
  }) : _service =
      service ?? const LandConverterService();

  final LandConverterService _service;

  // =========================================
  // State
  // =========================================

  LandUnit selectedUnit =
      LandUnit.shotok;

  String inputValue = '';

  List<ConversionResult> results = [];

  String? errorMessage;

  // =========================================
  // Select Unit
  // =========================================

  double? selectUnit(LandUnit unit) {
    if (selectedUnit == unit) {
      return null;
    }

    final oldValue =
    double.tryParse(
      inputValue.trim(),
    );

    double? convertedValue;

    if (oldValue != null) {
      final convertedResults =
      _service.convert(
        value: oldValue,
        fromUnit: selectedUnit,
      );

      for (final result
      in convertedResults) {
        if (result.unit == unit) {
          convertedValue =
              result.value;
          break;
        }
      }
    }

    selectedUnit = unit;

    if (convertedValue != null) {
      inputValue =
          _formatInput(convertedValue);
    }

    _convert();

    notifyListeners();

    return convertedValue;
  }

  // =========================================
  // Input Changed
  // =========================================

  void updateInput(String value) {
    inputValue = value;

    _convert();

    notifyListeners();
  }

  // =========================================
  // Convert
  // =========================================

  void _convert() {
    final text =
    inputValue.trim();

    if (text.isEmpty) {
      results = [];
      errorMessage = null;
      return;
    }

    final value =
    double.tryParse(text);

    if (value == null) {
      results = [];
      errorMessage =
      'সঠিক সংখ্যা লিখুন।';
      return;
    }

    if (value < 0) {
      results = [];
      errorMessage =
      'ঋণাত্মক সংখ্যা দেওয়া যাবে না।';
      return;
    }

    try {
      results = _service.convert(
        value: value,
        fromUnit: selectedUnit,
      );

      errorMessage = null;
    } catch (_) {
      results = [];
      errorMessage =
      'রূপান্তর করার সময় সমস্যা হয়েছে।';
    }
  }

  // =========================================
  // Reset
  // =========================================

  void reset() {
    selectedUnit =
        LandUnit.shotok;

    inputValue = '';

    results = [];

    errorMessage = null;

    notifyListeners();
  }

  // =========================================
  // Format
  // =========================================

  String _formatInput(double value) {
    if (value == value.roundToDouble()) {
      return value
          .toInt()
          .toString();
    }

    return value
        .toStringAsFixed(4)
        .replaceFirst(
      RegExp(r'\.?0+$'),
      '',
    );
  }
}