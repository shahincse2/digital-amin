import 'package:digital_amin/core/constants/land_constants.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/core/utils/number_parser.dart';

import '../models/measurement_input.dart';
import '../models/measurement_method.dart';
import '../models/measurement_value.dart';

/// একটি মাপের ঘরের তিনটি লেখা (প্রথম, দ্বিতীয়, ইঞ্চি)।
///
/// মাধ্যম বদলালে বা অ্যাপ নিজে ঘর ভরলে লেখাগুলো এখান থেকে আসে।
class MeasurementFieldText {
  const MeasurementFieldText({
    this.primary = '',
    this.secondary = '',
    this.inch = '',
  });

  /// [input]-এর এখনকার লেখা।
  factory MeasurementFieldText.of(MeasurementInput input) {
    return MeasurementFieldText(
      primary: input.primaryController.text,
      secondary: input.secondaryController.text,
      inch: input.inchController.text,
    );
  }

  final String primary;
  final String secondary;
  final String inch;

  /// তিনটি লেখাই ফাঁকা কি না।
  bool get isBlank =>
      primary.trim().isEmpty && secondary.trim().isEmpty && inch.trim().isEmpty;

  /// ঘরে এখনও ঠিক এই লেখাগুলোই আছে কি না।
  bool matches(MeasurementInput input) =>
      input.primaryController.text == primary &&
      input.secondaryController.text == secondary &&
      input.inchController.text == inch;

  /// [from] মাধ্যমের এই লেখাকে [to] মাধ্যমের লেখায় বদলায়।
  ///
  /// ফাঁকা বা পড়া যায় না এমন লেখায় ফাঁকা লেখা দেয়।
  MeasurementFieldText convert(MeasurementMethod from, MeasurementMethod to) {
    if (from == to || isBlank) return this;

    double number(String text) =>
        text.trim().isEmpty ? 0 : (NumberParser.tryParse(text) ?? double.nan);

    final value = MeasurementValue(
      primary: number(primary),
      secondary: from == MeasurementMethod.guniya ? 0 : number(secondary),
      inch: number(inch),
    );
    final feet = value.toFeet(from);
    if (!feet.isFinite || feet <= 0) return const MeasurementFieldText();
    return MeasurementFieldText.fromFeet(feet, to);
  }

  /// ফুটের মাপকে ঘরগুলোর লেখায় ভাঙে (০.১ ইঞ্চি পর্যন্ত)।
  ///
  /// - ফুট: ফুট + ইঞ্চি (যেমন ৩২ ফুট ০.৪ ইঞ্চি)
  /// - গুনিয়া: দশমিকসহ লিংক + ১২ এর কম ইঞ্চি (যেমন ৩.২ লিংক ০.৪ ইঞ্চি)
  /// - নল: নল + হাত + ইঞ্চি
  factory MeasurementFieldText.fromFeet(double feet, MeasurementMethod method) {
    // সব হিসাব ০.১ ইঞ্চির পূর্ণসংখ্যায়, যাতে দশমিকের ভুল না জমে।
    final tenths = (feet * LandConstants.inchesPerFoot * 10).round();
    const tenthsPerFoot = 120;

    switch (method) {
      case MeasurementMethod.feet:
        return MeasurementFieldText(
          primary: _number(tenths ~/ tenthsPerFoot),
          secondary: _tenths(tenths % tenthsPerFoot),
        );
      case MeasurementMethod.guniya:
        // ইঞ্চির ঘরে ১২ এর কম থাকে; পূর্ণ ফুট দশমিকসহ লিংকে যায় (১ ফুট = ০.১ লিংক)।
        final wholeFeet = tenths ~/ tenthsPerFoot;
        return MeasurementFieldText(
          primary: _decimal(wholeFeet / LandConstants.feetPerGuniya),
          inch: _tenths(tenths % tenthsPerFoot),
        );
      case MeasurementMethod.nol:
        const tenthsPerNol = 720; // ৬ ফুট
        const tenthsPerHat = 180; // ১৮ ইঞ্চি
        final rest = tenths % tenthsPerNol;
        return MeasurementFieldText(
          primary: _number(tenths ~/ tenthsPerNol),
          secondary: _number(rest ~/ tenthsPerHat),
          inch: _tenths(rest % tenthsPerHat),
        );
    }
  }

  /// পূর্ণসংখ্যা লেখা; শূন্য হলে ফাঁকা (ঘর ফাঁকা থাকাই ভালো)।
  static String _number(int value) => value == 0 ? '' : '$value'.localized;

  /// ০.১ এককের সংখ্যা ([tenths] ÷ ১০); শূন্য হলে ফাঁকা।
  static String _tenths(int tenths) => _decimal(tenths / 10);

  /// ২ দশমিক পর্যন্ত, শেষের শূন্য ছাড়া; শূন্য হলে ফাঁকা।
  static String _decimal(double value) {
    var text = value.toStringAsFixed(2);
    if (text.contains('.')) {
      text = text
          .replaceFirst(RegExp(r'0+$'), '')
          .replaceFirst(RegExp(r'\.$'), '');
    }
    return text == '0' ? '' : text.localized;
  }
}
