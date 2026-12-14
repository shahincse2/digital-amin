/// সংখ্যা কোন অঙ্কে দেখানো/লেখা হবে।
///
/// ভেতরে সংরক্ষণ ও হিসাব সবসময় ইংরেজি অঙ্কে ([NumberParser] সব অঙ্ক পড়তে পারে);
/// এই স্টাইল শুধু ইউজার যা দেখে ও লেখে তার জন্য।
enum DigitStyle {
  bangla,
  english;

  static const String _bangla = '০১২৩৪৫৬৭৮৯';

  /// [ascii]-এর `0-9` অঙ্কগুলোকে এই স্টাইলে বদলায়; বাকি অক্ষর যেমন আছে তেমন।
  String apply(String ascii) {
    if (this == english) return ascii;
    final buffer = StringBuffer();
    for (final char in ascii.split('')) {
      final code = char.codeUnitAt(0) - 0x30;
      buffer.write(code >= 0 && code <= 9 ? _bangla[code] : char);
    }
    return buffer.toString();
  }
}

/// ইনপুট ও লেখার অঙ্কের স্টাইল (সব স্ক্রিনে একই)।
///
/// TODO(settings): ভাষা সেটিংস এলে এটা সেখান থেকে আসবে।
const DigitStyle kInputDigitStyle = DigitStyle.bangla;

/// স্ক্রিনে দেখানো লেখার সংখ্যাকে ইউজারের অঙ্কে বদলায়: `'5.48 শতক'.localized`।
extension LocalizedDigits on String {
  String get localized => kInputDigitStyle.apply(this);
}
