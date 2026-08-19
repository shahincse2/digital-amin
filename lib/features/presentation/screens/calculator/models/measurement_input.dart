import 'package:flutter/material.dart';

import '../models/measurement_method.dart';

class MeasurementInput {
  final TextEditingController primaryController;
  final TextEditingController secondaryController;
  final TextEditingController inchController;

  MeasurementInput()
      : primaryController = TextEditingController(),
        secondaryController = TextEditingController(),
        inchController = TextEditingController();

  String get primaryValue => primaryController.text.trim();

  String get secondaryValue => secondaryController.text.trim();

  String get inchValue => inchController.text.trim();

  bool get isEmpty =>
      primaryValue.isEmpty &&
          secondaryValue.isEmpty &&
          inchValue.isEmpty;

  // =========================================================
  // Parse Number
  // =========================================================

  double _number(String text) {
    final input = text.trim();

    if (input.isEmpty) {
      return 0;
    }

    final normalized = input
        .replaceAll('০', '0')
        .replaceAll('১', '1')
        .replaceAll('২', '2')
        .replaceAll('৩', '3')
        .replaceAll('৪', '4')
        .replaceAll('৫', '5')
        .replaceAll('৬', '6')
        .replaceAll('৭', '7')
        .replaceAll('৮', '8')
        .replaceAll('৯', '9')
        .replaceAll('٫', '.')
        .replaceAll(',', '');

    final parsed = double.tryParse(normalized);

    if (parsed == null) {
      throw FormatException(
        'সঠিক সংখ্যা লিখুন: $text',
      );
    }

    if (parsed < 0) {
      throw const FormatException(
        'ঋণাত্মক মাপ দেওয়া যাবে না।',
      );
    }

    return parsed;
  }

  // =========================================================
  // Convert To Feet
  // =========================================================

  /// সব input-কে ফুটে convert করে।
  ///
  /// Feet:
  ///   primary   = ফুট
  ///   secondary = ইঞ্চি
  ///
  /// Guniya:
  ///   primary   = গুনিয়া
  ///   secondary = অতিরিক্ত ফুট
  ///   inch      = অতিরিক্ত ইঞ্চি
  ///
  /// Nol:
  ///   primary   = নল
  ///   secondary = হাত
  ///   inch      = ইঞ্চি
  double toFeet(MeasurementMethod method) {
    final primary = _number(primaryValue);
    final secondary = _number(secondaryValue);
    final inch = _number(inchValue);

    switch (method) {
    // -------------------------------------------------------
    // Feet
    // -------------------------------------------------------

      case MeasurementMethod.feet:
      // 1 ফুট = 12 ইঞ্চি
        return primary + (secondary / 12);

    // -------------------------------------------------------
    // Guniya
    // -------------------------------------------------------

      case MeasurementMethod.guniya:
      // 1 গুনিয়া = 10 ফুট
        return (primary * 10) +
            secondary +
            (inch / 12);

    // -------------------------------------------------------
    // Nol
    // -------------------------------------------------------

      case MeasurementMethod.nol:
      // 1 নল = 4 হাত
      // 1 হাত = 18 ইঞ্চি = 1.5 ফুট
      // 1 নল = 6 ফুট
        return (primary * 6) +
            (secondary * 1.5) +
            (inch / 12);
    }
  }

  // =========================================================
  // Dispose
  // =========================================================

  void dispose() {
    primaryController.dispose();
    secondaryController.dispose();
    inchController.dispose();
  }
}