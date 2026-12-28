import 'package:digital_amin/core/utils/decimal_text.dart';
import 'package:digital_amin/core/utils/digit_style.dart';

import '../../converter/models/land_unit.dart';
import '../../converter/services/land_converter_service.dart';

/// বাটোয়ারার ফল দেখানোর লেখা (গোল না করে ৩ দশমিক পর্যন্ত)।
abstract final class PartitionText {
  static String number(double value) => DecimalText.grouped(value).localized;

  /// "৫ শতক • ১০ কাঠা • ২১৭৮ বর্গফুট"। [focus] (ইউজারের বাছা একক) সবার আগে আসে।
  static String amount(
    double squareFeet,
    LandConverterService converter, {
    LandUnit focus = LandUnit.shotok,
  }) {
    const usual = [LandUnit.shotok, LandUnit.katha, LandUnit.squareFeet];
    return [
      focus,
      ...usual.where((unit) => unit != focus),
    ].map((unit) => value(squareFeet, unit, converter)).join(' • ');
  }

  /// এক এককে মান, যেমন "১,০৮৮ বর্গফুট"।
  static String value(
    double squareFeet,
    LandUnit unit,
    LandConverterService converter,
  ) =>
      '${number(squareFeet / converter.squareFeetPer(unit))} ${unit.shortLabel}';

  /// ফোকাসের পরে দেখানোর একটি বেশি-ব্যবহৃত একক।
  static LandUnit partner(LandUnit focus) =>
      focus == LandUnit.shotok ? LandUnit.squareFeet : LandUnit.shotok;

  /// ফোকাস বাদে প্রচলিত চার এককের মান: "২.৪৯৮ শতক • ১.৫১১ কাঠা • ০.০৭৫ বিঘা"।
  static String others(
    double squareFeet,
    LandUnit focus,
    LandConverterService converter,
  ) {
    const usual = [
      LandUnit.shotok,
      LandUnit.katha,
      LandUnit.bigha,
      LandUnit.squareFeet,
    ];
    return usual
        .where((unit) => unit != focus)
        .map((unit) => value(squareFeet, unit, converter))
        .join(' • ');
  }
}
