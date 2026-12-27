import 'dart:math' as math;

import 'package:digital_amin/core/constants/land_constants.dart';
import 'package:digital_amin/core/constants/land_unit_system.dart';
import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/core/utils/digit_style.dart';

import '../../converter/models/land_unit.dart';
import '../../converter/services/land_converter_service.dart';
import 'work_format.dart';

/// এককটি কীভাবে বর্গফুট হয় তার ছোট ব্যাখ্যা (যেগুলোর ব্যাখ্যা আছে শুধু সেগুলোর)।
/// সব মান আসল হিসাবের একই জায়গা থেকে আসে, তাই কখনো আলাদা হয় না।
List<String> unitWorkNotes(LandUnit unit, LandUnitSystem units) {
  final l10n = appL10n;
  final converter = LandConverterService(units: units);
  String n(double v) => WorkFormat.number(v);
  String sq(LandUnit u) => WorkFormat.withUnit(
    converter.squareFeetPer(u),
    LandUnit.squareFeet.shortLabel,
  );
  String split(LandUnit parent, int by) => l10n.guideNoteSplit(
    unit.shortLabel,
    parent.shortLabel,
    '$by'.localized,
    n(converter.squareFeetPer(parent)),
    sq(unit),
  );

  final note = switch (unit) {
    LandUnit.bigha =>
      units.bigha == BighaDefinition.governmentNol
          ? l10n.guideNoteBigha(
              n(LandConstants.squareFeetPerSquareNol),
              sq(unit),
            )
          : l10n.guideNoteBighaShotok(
              n(LandConstants.squareFeetPerShotok),
              sq(unit),
            ),
    LandUnit.kani =>
      units.kani == KaniDefinition.governmentNol
          ? l10n.guideNoteKani(
              n(LandConstants.squareFeetPerSquareNol8Hat),
              sq(unit),
            )
          : l10n.guideNoteKaniShotok(
              n(LandConstants.squareFeetPerShotok),
              sq(unit),
            ),
    LandUnit.katha => split(LandUnit.bigha, 20),
    LandUnit.chotak => split(LandUnit.katha, 16),
    LandUnit.gonda => split(LandUnit.kani, 20),
    LandUnit.kora => split(LandUnit.gonda, 4),
    LandUnit.kranti => split(LandUnit.kora, 3),
    LandUnit.til => split(LandUnit.kranti, 20),
    LandUnit.squareHat => _square(unit, LandConstants.feetPerHat, sq(unit)),
    LandUnit.squareYard => _square(
      unit,
      math.sqrt(LandConstants.squareFeetPerSquareYard),
      sq(unit),
    ),
    LandUnit.squareNol => _square(unit, LandConstants.feetPerNol, sq(unit)),
    LandUnit.squareNolEightHat => _square(
      unit,
      LandConstants.feetPerNol * 2,
      sq(unit),
    ),
    LandUnit.squareFeet ||
    LandUnit.squareMeter ||
    LandUnit.shotok ||
    LandUnit.acre ||
    LandUnit.hectare => null,
  };
  return [if (note != null) note.localized];
}

String _square(LandUnit unit, double side, String sqft) {
  return appL10n
      .guideNoteSquare(unit.shortLabel, WorkFormat.number(side), sqft)
      .localized;
}
