import 'package:digital_amin/core/constants/land_constants.dart';

import '../models/conversion_result.dart';
import '../models/land_unit.dart';

/// এক এককের মান থেকে সব এককে রূপান্তর করে (মাঝখানে বর্গফুট)।
class LandConverterService {
  const LandConverterService();

  /// [value]-কে [fromUnit] থেকে সব [LandUnit]-এ রূপান্তর করে।
  List<ConversionResult> convert({
    required double value,
    required LandUnit fromUnit,
  }) {
    if (value.isNaN || value.isInfinite || value < 0) {
      throw ArgumentError('ঋণাত্মক সংখ্যা দেওয়া যাবে না।');
    }

    final squareFeet = value * squareFeetPer(fromUnit);

    return [
      for (final unit in LandUnit.values)
        ConversionResult(unit: unit, value: squareFeet / squareFeetPer(unit)),
    ];
  }

  /// ১ একক = কত বর্গফুট।
  static double squareFeetPer(LandUnit unit) {
    return switch (unit) {
      LandUnit.squareFeet => 1,
      LandUnit.squareMeter => LandConstants.squareFeetPerSquareMeter,
      LandUnit.squareYard => LandConstants.squareFeetPerSquareYard,
      LandUnit.squareHat => LandConstants.squareFeetPerSquareHat,
      LandUnit.shotok => LandConstants.squareFeetPerShotok,
      LandUnit.acre => LandConstants.squareFeetPerAcre,
      LandUnit.hectare => LandConstants.squareFeetPerHectare,
      LandUnit.bigha => LandConstants.squareFeetPerBigha,
      LandUnit.katha => LandConstants.squareFeetPerKatha,
      LandUnit.chotak => LandConstants.squareFeetPerChotak,
      LandUnit.kani => LandConstants.squareFeetPerKani,
      LandUnit.gonda => LandConstants.squareFeetPerGonda,
      LandUnit.kora => LandConstants.squareFeetPerKora,
      LandUnit.kranti => LandConstants.squareFeetPerKranti,
      LandUnit.til => LandConstants.squareFeetPerTil,
      LandUnit.squareNol => LandConstants.squareFeetPerSquareNol,
      LandUnit.squareNolEightHat => LandConstants.squareFeetPerSquareNol8Hat,
    };
  }
}
