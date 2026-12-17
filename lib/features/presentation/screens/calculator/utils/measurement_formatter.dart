import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/core/constants/land_constants.dart';
import 'package:digital_amin/core/utils/decimal_text.dart';
import 'package:digital_amin/core/utils/digit_style.dart';

import '../models/measurement_method.dart';

class MeasurementFormatter {
  const MeasurementFormatter._();

  /// সর্বোচ্চ ২ দশমিক, ইউজারের অঙ্কে।
  static String formatNumber(double value) =>
      DecimalText.trimmed(value).localized;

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

    return appL10n.feetAndInch(
      '$finalFeet'.localized,
      '$inches'.localized,
    );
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