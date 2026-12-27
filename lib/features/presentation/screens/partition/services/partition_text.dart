import 'package:digital_amin/core/utils/decimal_text.dart';
import 'package:digital_amin/core/utils/digit_style.dart';

import '../../converter/models/land_unit.dart';
import '../../converter/services/land_converter_service.dart';

/// বাটোয়ারার ফল দেখানোর লেখা (গোল না করে ৩ দশমিক পর্যন্ত)।
abstract final class PartitionText {
  static String number(double value) => DecimalText.grouped(value).localized;

  /// "৫ শতক • ১০ কাঠা • ২১৭৮ বর্গফুট"।
  static String amount(double squareFeet, LandConverterService converter) {
    String part(LandUnit unit) =>
        '${number(squareFeet / converter.squareFeetPer(unit))} ${unit.shortLabel}';
    return [
      part(LandUnit.shotok),
      part(LandUnit.katha),
      part(LandUnit.squareFeet),
    ].join(' • ');
  }
}
