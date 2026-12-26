import 'package:digital_amin/core/utils/decimal_text.dart';

/// টাকার অঙ্ক বাংলাদেশি কায়দায় সাজায়: ১০,০০,০০০ (লক্ষ-কোটি হিসাবে কমা)।
abstract final class TakaText {
  /// গোল না করে ৩ দশমিক পর্যন্ত দেখায় (শেষের শূন্য বাদ)।
  /// ফল ইংরেজি অঙ্কে; দেখানোর সময় `.localized` দিন।
  static String format(double value) {
    final parts = DecimalText.trimmed(value).split('.');
    final integer = _lakhGrouping(parts[0]);
    return parts.length > 1 ? '$integer.${parts[1]}' : integer;
  }

  static String _lakhGrouping(String digits) {
    if (digits.length <= 3) return digits;

    final head = digits.substring(0, digits.length - 3);
    final tail = digits.substring(digits.length - 3);
    final pairs = head.replaceAllMapped(
      RegExp(r'\B(?=(\d{2})+(?!\d))'),
      (_) => ',',
    );
    return '$pairs,$tail';
  }
}
