import '../constants/land_converter_constants.dart';
import '../models/conversion_result.dart';
import '../models/land_unit.dart';

class LandConverterService {
  const LandConverterService();

  // =========================================
  // Convert
  // =========================================

  List<ConversionResult> convert({
    required double value,
    required LandUnit fromUnit,
  }) {
    if (value < 0) {
      throw ArgumentError(
        'ঋণাত্মক সংখ্যা দেওয়া যাবে না।',
      );
    }

    final squareFeet = _toSquareFeet(
      value: value,
      unit: fromUnit,
    );

    return LandUnit.values.map(
          (unit) {
        return ConversionResult(
          unit: unit,
          value: _fromSquareFeet(
            squareFeet: squareFeet,
            unit: unit,
          ),
        );
      },
    ).toList();
  }

  // =========================================
  // To Square Feet
  // =========================================

  double _toSquareFeet({
    required double value,
    required LandUnit unit,
  }) {
    switch (unit) {
      case LandUnit.squareFeet:
        return value;

      case LandUnit.shotok:
        return value *
            LandConverterConstants
                .squareFeetPerShotok;

      case LandUnit.acre:
        return value *
            LandConverterConstants
                .squareFeetPerAcre;

      case LandUnit.hectare:
        return value *
            LandConverterConstants
                .squareFeetPerHectare;

      case LandUnit.bigha:
        return value *
            LandConverterConstants
                .squareFeetPerBigha;

      case LandUnit.katha:
        return value *
            LandConverterConstants
                .squareFeetPerKatha;

      case LandUnit.chotak:
        return value *
            LandConverterConstants
                .squareFeetPerChotak;

      case LandUnit.kani:
        return value *
            LandConverterConstants
                .squareFeetPerKani;

      case LandUnit.gonda:
        return value *
            LandConverterConstants
                .squareFeetPerGonda;

      case LandUnit.kora:
        return value *
            LandConverterConstants
                .squareFeetPerKora;

      case LandUnit.kranti:
        return value *
            LandConverterConstants
                .squareFeetPerKranti;

      case LandUnit.til:
        return value *
            LandConverterConstants
                .squareFeetPerTil;

      case LandUnit.squareNol:
        return value *
            LandConverterConstants
                .squareFeetPerSquareNol;
    }
  }

  // =========================================
  // From Square Feet
  // =========================================

  double _fromSquareFeet({
    required double squareFeet,
    required LandUnit unit,
  }) {
    switch (unit) {
      case LandUnit.squareFeet:
        return squareFeet;

      case LandUnit.shotok:
        return squareFeet /
            LandConverterConstants
                .squareFeetPerShotok;

      case LandUnit.acre:
        return squareFeet /
            LandConverterConstants
                .squareFeetPerAcre;

      case LandUnit.hectare:
        return squareFeet /
            LandConverterConstants
                .squareFeetPerHectare;

      case LandUnit.bigha:
        return squareFeet /
            LandConverterConstants
                .squareFeetPerBigha;

      case LandUnit.katha:
        return squareFeet /
            LandConverterConstants
                .squareFeetPerKatha;

      case LandUnit.chotak:
        return squareFeet /
            LandConverterConstants
                .squareFeetPerChotak;

      case LandUnit.kani:
        return squareFeet /
            LandConverterConstants
                .squareFeetPerKani;

      case LandUnit.gonda:
        return squareFeet /
            LandConverterConstants
                .squareFeetPerGonda;

      case LandUnit.kora:
        return squareFeet /
            LandConverterConstants
                .squareFeetPerKora;

      case LandUnit.kranti:
        return squareFeet /
            LandConverterConstants
                .squareFeetPerKranti;

      case LandUnit.til:
        return squareFeet /
            LandConverterConstants
                .squareFeetPerTil;

      case LandUnit.squareNol:
        return squareFeet /
            LandConverterConstants
                .squareFeetPerSquareNol;
    }
  }
}