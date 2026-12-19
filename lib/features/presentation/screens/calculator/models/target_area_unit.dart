import 'package:digital_amin/core/constants/land_constants.dart';
import 'package:digital_amin/core/constants/land_unit_system.dart';
import 'package:digital_amin/core/l10n/app_l10n.dart';

/// "মোট জমি" যে এককে লেখা হয়।
enum TargetAreaUnit {
  shotok,
  katha,
  bigha,
  squareFeet;

  /// এক একক = কত বর্গফুট (কাঠা ও বিঘা সেটিংসের সংজ্ঞা অনুযায়ী)।
  double squareFeetPerUnit(LandUnitSystem units) => switch (this) {
    TargetAreaUnit.shotok => LandConstants.squareFeetPerShotok,
    TargetAreaUnit.katha => units.squareFeetPerKatha,
    TargetAreaUnit.bigha => units.squareFeetPerBigha,
    TargetAreaUnit.squareFeet => 1,
  };

  /// বেছে নেওয়া ভাষায় এককের ছোট নাম।
  String get label {
    final l10n = appL10n;
    return switch (this) {
      TargetAreaUnit.shotok => l10n.unitShotokShort,
      TargetAreaUnit.katha => l10n.unitKathaShort,
      TargetAreaUnit.bigha => l10n.unitBighaShort,
      TargetAreaUnit.squareFeet => l10n.unitSquareFeetShort,
    };
  }
}
