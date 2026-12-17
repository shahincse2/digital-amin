import 'package:digital_amin/core/l10n/app_l10n.dart';

/// রূপান্তরযোগ্য জমির একক। এই ক্রমেই ফলাফলের তালিকা দেখায়।
enum LandUnit {
  squareFeet,
  squareMeter,
  squareYard,
  squareHat,
  shotok,
  acre,
  hectare,
  bigha,
  katha,
  chotak,
  kani,
  gonda,
  kora,
  kranti,
  til,
  squareNol,
  squareNolEightHat;

  /// ড্রপডাউনে দেখানোর পূর্ণ নাম (বেছে নেওয়া ভাষায়)।
  String get label {
    final l10n = appL10n;
    return switch (this) {
      LandUnit.squareFeet => l10n.unitSquareFeet,
      LandUnit.squareMeter => l10n.unitSquareMeter,
      LandUnit.squareYard => l10n.unitSquareYard,
      LandUnit.squareHat => l10n.unitSquareHat,
      LandUnit.shotok => l10n.unitShotok,
      LandUnit.acre => l10n.unitAcre,
      LandUnit.hectare => l10n.unitHectare,
      LandUnit.bigha => l10n.unitBigha,
      LandUnit.katha => l10n.unitKatha,
      LandUnit.chotak => l10n.unitChotak,
      LandUnit.kani => l10n.unitKani,
      LandUnit.gonda => l10n.unitGonda,
      LandUnit.kora => l10n.unitKora,
      LandUnit.kranti => l10n.unitKranti,
      LandUnit.til => l10n.unitTil,
      LandUnit.squareNol => l10n.unitSquareNol,
      LandUnit.squareNolEightHat => l10n.unitSquareNolEight,
    };
  }

  /// ফলাফলের কার্ডে দেখানোর সংক্ষিপ্ত নাম (বেছে নেওয়া ভাষায়)।
  String get shortLabel {
    final l10n = appL10n;
    return switch (this) {
      LandUnit.squareFeet => l10n.unitSquareFeetShort,
      LandUnit.squareMeter => l10n.unitSquareMeterShort,
      LandUnit.squareYard => l10n.unitSquareYardShort,
      LandUnit.squareHat => l10n.unitSquareHatShort,
      LandUnit.shotok => l10n.unitShotokShort,
      LandUnit.acre => l10n.unitAcreShort,
      LandUnit.hectare => l10n.unitHectareShort,
      LandUnit.bigha => l10n.unitBighaShort,
      LandUnit.katha => l10n.unitKathaShort,
      LandUnit.chotak => l10n.unitChotakShort,
      LandUnit.kani => l10n.unitKaniShort,
      LandUnit.gonda => l10n.unitGondaShort,
      LandUnit.kora => l10n.unitKoraShort,
      LandUnit.kranti => l10n.unitKrantiShort,
      LandUnit.til => l10n.unitTilShort,
      LandUnit.squareNol => l10n.unitSquareNolShort,
      LandUnit.squareNolEightHat => l10n.unitSquareNolEightShort,
    };
  }
}
