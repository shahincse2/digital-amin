import 'package:digital_amin/core/utils/digit_style.dart';

class NumberFormatter {
  const NumberFormatter._();

  /// শতক সর্বোচ্চ ২ দশমিকে, ইউজারের অঙ্কে (যেমন `৫.৪৮`)।
  static String shotok(double value) {
    return value
        .toStringAsFixed(2)
        .replaceFirst(RegExp(r'\.?0+$'), '')
        .localized;
  }
}
