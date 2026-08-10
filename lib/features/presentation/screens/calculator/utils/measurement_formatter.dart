import '../constants/land_measurement_constants.dart';
import '../models/measurement_method.dart';

class MeasurementFormatter {
  const MeasurementFormatter._();

  static String formatNumber(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }

    return value
        .toStringAsFixed(2)
        .replaceFirst(
      RegExp(r'\.?0+$'),
      '',
    );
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
            LandMeasurementConstants.feetPerGuniya;

      case MeasurementMethod.nol:
        return value *
            LandMeasurementConstants.feetPerNol;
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

    return '$finalFeet ফুট $inches ইঞ্চি';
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