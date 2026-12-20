import 'package:flutter/services.dart';

import 'digit_style.dart';
import 'number_parser.dart';

/// শুধু সংখ্যা লিখতে দেয়। বাংলা, ইংরেজি ও আরবি অঙ্ক নেয়,
/// আর সবই [style]-এর (না দিলে সেটিংসের) অঙ্কে দেখায়। অন্য কোনো অক্ষর লেখা যায় না।
class DigitInputFormatter extends TextInputFormatter {
  /// শুধু পূর্ণ সংখ্যা (দাগ, খতিয়ান, জে.এল. নম্বর)।
  const DigitInputFormatter.integer({this.style}) : allowDecimal = false;

  /// একটি দশমিক বিন্দু সহ সংখ্যা (মাপ)।
  const DigitInputFormatter.decimal({this.style}) : allowDecimal = true;

  /// `null` হলে ইউজারের বেছে নেওয়া অঙ্ক ([currentDigitStyle]) চলে।
  final DigitStyle? style;
  final bool allowDecimal;

  /// [text] থেকে অনুমোদিত অক্ষর রেখে [style]-এ সাজায়।
  String clean(String text) {
    final buffer = StringBuffer();
    var seenDot = false;
    for (final char in text.split('')) {
      final ascii = NumberParser.normalize(char);
      if (ascii.length == 1 && '0123456789'.contains(ascii)) {
        buffer.write((style ?? currentDigitStyle).apply(ascii));
      } else if (allowDecimal && !seenDot && (char == '.' || char == '٫')) {
        seenDot = true;
        buffer.write('.');
      }
    }
    return buffer.toString();
  }

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = clean(newValue.text);
    if (text == newValue.text) return newValue;

    final offset = newValue.selection.baseOffset;
    final cursor = offset < 0
        ? text.length
        : clean(
            newValue.text.substring(0, offset),
          ).length.clamp(0, text.length);

    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: cursor),
    );
  }
}
