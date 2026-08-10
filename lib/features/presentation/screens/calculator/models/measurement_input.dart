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

  String get secondaryValue =>
      secondaryController.text.trim();

  String get inchValue =>
      inchController.text.trim();

  bool get isEmpty =>
      primaryValue.isEmpty &&
          secondaryValue.isEmpty &&
          inchValue.isEmpty;

  double _number(
      String value,
      ) {
    return double.tryParse(value) ?? 0;
  }

  /// সব input-কে ফুটে convert করে।
  double toFeet(
      MeasurementMethod method,
      ) {
    final primary = _number(primaryValue);
    final secondary = _number(secondaryValue);
    final inch = _number(inchValue);

    switch (method) {
      case MeasurementMethod.feet:
      // primary = ফুট
      // secondary = ইঞ্চি
        return primary + (secondary / 12);

      case MeasurementMethod.guniya:
      // primary = গুনিয়া
      // secondary = অতিরিক্ত ফুট
      // inch = অতিরিক্ত ইঞ্চি
        return (primary * 10) +
            secondary +
            (inch / 12);

      case MeasurementMethod.nol:
      // primary = নল
      // secondary = হাত
      // inch = ইঞ্চি
      //
      // 1 নল = 4 হাত
      // 1 হাত = 18 ইঞ্চি = 1.5 ফুট
        return (primary * 4 * 1.5) +
            (secondary * 1.5) +
            (inch / 12);
    }
  }

  void dispose() {
    primaryController.dispose();
    secondaryController.dispose();
    inchController.dispose();
  }
}