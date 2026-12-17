import 'package:digital_amin/core/constants/land_constants.dart';
import 'package:digital_amin/core/constants/land_unit_system.dart';

import '../models/conversion_result.dart';
import '../models/land_unit.dart';

/// এক এককের মান থেকে সব এককে রূপান্তর করে (মাঝখানে বর্গফুট)।
class LandConverterService {
  const LandConverterService({this.units = LandUnitSystem.standard});

  /// বিঘা ও কানির সংজ্ঞা (সেটিংস থেকে)।
  final LandUnitSystem units;

  /// [value]-কে [fromUnit] থেকে সব [LandUnit]-এ রূপান্তর করে।
  List<ConversionResult> convert({
    required double value,
    required LandUnit fromUnit,
  }) {
    if (value.isNaN || value.isInfinite || value < 0) {
      throw ArgumentError('value must be finite and not negative');
    }

    final squareFeet = value * squareFeetPer(fromUnit);

    return [
      for (final unit in LandUnit.values)
        ConversionResult(unit: unit, value: squareFeet / squareFeetPer(unit)),
    ];
  }

  /// ১ একক = কত বর্গফুট।
  double squareFeetPer(LandUnit unit) {
    return switch (unit) {
      LandUnit.squareFeet => 1,
      LandUnit.squareMeter => LandConstants.squareFeetPerSquareMeter,
      LandUnit.squareYard => LandConstants.squareFeetPerSquareYard,
      LandUnit.squareHat => LandConstants.squareFeetPerSquareHat,
      LandUnit.shotok => LandConstants.squareFeetPerShotok,
      LandUnit.acre => LandConstants.squareFeetPerAcre,
      LandUnit.hectare => LandConstants.squareFeetPerHectare,
      LandUnit.bigha => units.squareFeetPerBigha,
      LandUnit.katha => units.squareFeetPerKatha,
      LandUnit.chotak => units.squareFeetPerChotak,
      LandUnit.kani => units.squareFeetPerKani,
      LandUnit.gonda => units.squareFeetPerGonda,
      LandUnit.kora => units.squareFeetPerKora,
      LandUnit.kranti => units.squareFeetPerKranti,
      LandUnit.til => units.squareFeetPerTil,
      LandUnit.squareNol => LandConstants.squareFeetPerSquareNol,
      LandUnit.squareNolEightHat => LandConstants.squareFeetPerSquareNol8Hat,
    };
  }
}
