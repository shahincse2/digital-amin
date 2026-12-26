import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/core/constants/land_constants.dart';
import 'package:digital_amin/core/utils/decimal_text.dart';
import 'package:digital_amin/core/utils/digit_style.dart';

import '../models/measurement_method.dart';

class MeasurementFormatter {
  const MeasurementFormatter._();

  /// সর্বোচ্চ ৩ দশমিক, ইউজারের অঙ্কে।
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
        return value * LandConstants.feetPerGuniya;

      case MeasurementMethod.nol:
        return value * LandConstants.feetPerNol;
    }
  }

  /// ফুট ও ইঞ্চি; ইঞ্চি পূর্ণসংখ্যায় গোল না করে ৩ দশমিক পর্যন্ত দেখায়।
  static String feetAndInch(double feet) {
    final wholeFeet = feet.floor();
    var inches = DecimalText.trimmed((feet - wholeFeet) * 12);
    var finalFeet = wholeFeet;

    // ১১.৯৯৯৭ ইঞ্চি দেখানোর সময় "১২" হয়ে গেলে এক ফুট যোগ করে ইঞ্চি শূন্য।
    if (inches == '12') {
      finalFeet++;
      inches = '0';
    }

    return appL10n.feetAndInch('$finalFeet'.localized, inches.localized);
  }

  static String inputToFeetAndInch({
    required double value,
    required MeasurementMethod method,
  }) {
    final feet = toFeet(value: value, method: method);

    return feetAndInch(feet);
  }
}
