/// ইংরেজি, বাংলা ও আরবি অঙ্কে লেখা সংখ্যা পড়ার একমাত্র জায়গা।
abstract final class NumberParser {
  static const String _bangla = '০১২৩৪৫৬৭৮৯';
  static const String _arabic = '٠١٢٣٤٥٦٧٨٩';

  /// অঙ্কগুলোকে ইংরেজিতে বদলায় এবং কমা/ফাঁকা সরায়। যেমন "১,২৩৪.৫" → "1234.5"।
  static String normalize(String input) {
    final buffer = StringBuffer();
    for (final char in input.trim().split('')) {
      final bangla = _bangla.indexOf(char);
      final arabic = _arabic.indexOf(char);
      if (bangla >= 0) {
        buffer.write(bangla);
      } else if (arabic >= 0) {
        buffer.write(arabic);
      } else if (char == '٫') {
        buffer.write('.');
      } else if (char != ',' && char != '٬' && char != ' ') {
        buffer.write(char);
      }
    }
    return buffer.toString();
  }

  /// সংখ্যা না হলে (বা অসীম/NaN হলে) `null` দেয়। ফাঁকা লেখাতেও `null`।
  static double? tryParse(String input) {
    final text = normalize(input);
    if (text.isEmpty) return null;
    final value = double.tryParse(text);
    if (value == null || value.isNaN || value.isInfinite) return null;
    return value;
  }
}
