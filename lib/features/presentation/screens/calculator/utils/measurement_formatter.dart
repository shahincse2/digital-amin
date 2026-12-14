import 'package:digital_amin/core/constants/land_constants.dart';
import 'package:digital_amin/core/utils/digit_style.dart';

import '../models/measurement_method.dart';

class MeasurementFormatter {
  const MeasurementFormatter._();

  static String formatNumber(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString().localized;
    }

    return value
        .toStringAsFixed(2)
        .replaceFirst(
      RegExp(r'\.?0+$'),
      '',
    )
        .localized;
  }

  static double toFeet({
    required double value,
    required MeasurementMethod method,
  }) {
    switch (method) {
      case MeasurementMethod.feet:
        return value;

      case MeasurementMethod.guniya:
        return value *
            LandConstants.feetPerGuniya;

      case MeasurementMethod.nol:
        return value *
            LandConstants.feetPerNol;
    }
  }

  static String feetAndInch(double feet) {
    final wholeFeet = feet.floor();

    final decimalFeet = feet - wholeFeet;

    var inches = (decimalFeet * 12).round();

    var finalFeet = wholeFeet;

    if (inches == 12) {
      finalFeet++;
      inches = 0;
    }

    return '$finalFeet ফুট $inches ইঞ্চি'.localized;
  }

  static String inputToFeetAndInch({
    required double value,
    required MeasurementMethod method,
  }) {
    final feet = toFeet(
      value: value,
      method: method,
    );

    return feetAndInch(feet);
  }
}