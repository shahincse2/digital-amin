import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/core/utils/number_parser.dart';
import 'package:flutter/material.dart';

import 'measurement_method.dart';
import 'measurement_value.dart';

/// ইনপুট ঘরের UI অবস্থা (TextEditingController)।
///
/// হিসাব ও সেভের জন্য [toValue] দিয়ে UI-মুক্ত [MeasurementValue] নিন।
class MeasurementInput {
  MeasurementInput()
      : primaryController = TextEditingController(),
        secondaryController = TextEditingController(),
        inchController = TextEditingController();

  final TextEditingController primaryController;
  final TextEditingController secondaryController;
  final TextEditingController inchController;

  String get primaryValue => primaryController.text.trim();
  String get secondaryValue => secondaryController.text.trim();
  String get inchValue => inchController.text.trim();

  bool get isEmpty =>
      primaryValue.isEmpty && secondaryValue.isEmpty && inchValue.isEmpty;

  /// লেখাগুলো সংখ্যায় বদলায়। ভুল বা ঋণাত্মক সংখ্যায় [FormatException] দেয়।
  MeasurementValue toValue() {
    return MeasurementValue(
      primary: _number(primaryValue),
      secondary: _number(secondaryValue),
      inch: _number(inchValue),
    );
  }

  double toFeet(MeasurementMethod method) => toValue().toFeet(method);

  double _number(String text) {
    if (text.isEmpty) return 0;

    final parsed = NumberParser.tryParse(text);
    if (parsed == null) {
      throw FormatException(appL10n.errInvalidNumberText(text));
    }
    if (parsed < 0) {
      throw FormatException(appL10n.errNegativeMeasure);
    }
    return parsed;
  }

  void dispose() {
    primaryController.dispose();
    secondaryController.dispose();
    inchController.dispose();
  }
}
