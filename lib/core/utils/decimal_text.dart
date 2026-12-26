/// দশমিক সংখ্যাকে লেখায় রূপ দেওয়া, "ঠিক মাঝখানে হলে উপরে গোল" নিয়মে।
///
/// কেন দরকার: `3.025.toStringAsFixed(2)` দেয় `3.02`, কারণ ৩.০২৫ কম্পিউটারে
/// বাইনারিতে ৩.০২৪৯৯৯… হিসেবে জমা থাকে। কৃষক হাতে হিসাব করলে ৩.০৩ পাবেন।
/// ফলাফল সবসময় ASCII অঙ্কে; দেখানোর সময় `.localized` দিন।
abstract final class DecimalText {
  /// হিসাবের ফল দেখানোর ডিফল্ট দশমিক ঘর। হিসাবের ভেতরে কোথাও গোল করা হয় না;
  /// শুধু পর্দায় দেখানোর সময় এই ঘর পর্যন্ত দেখায়।
  static const int displayDigits = 3;

  /// [digits] দশমিক ঘর পর্যন্ত, শেষে শূন্যসহ (`12.50`)।
  static String fixed(double value, {int digits = 2}) {
    return _round(value, digits).toStringAsFixed(digits);
  }

  /// [fixed], তবে অপ্রয়োজনীয় শূন্য ও দশমিক বাদ (`12.5`, `100`)।
  static String trimmed(double value, {int digits = displayDigits}) {
    return fixed(value, digits: digits).replaceFirst(RegExp(r'\.?0+$'), '');
  }

  /// [trimmed], তবে হাজারের কমা সহ (`14,400`, `14,374.8`)।
  static String grouped(double value, {int digits = displayDigits}) {
    final parts = trimmed(value, digits: digits).split('.');
    final integer = parts[0].replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (_) => ',',
    );
    return parts.length > 1 ? '$integer.${parts[1]}' : integer;
  }

  static double _round(double value, int digits) {
    var factor = 1.0;
    for (var i = 0; i < digits; i++) {
      factor *= 10;
    }
    // ১২ উল্লেখযোগ্য অঙ্কে নিলে বাইনারি ত্রুটি (…৪৯৯৯৯৯) মুছে যায়।
    final raw = value * factor;
    // এত বড় সংখ্যায় ১২ অঙ্কে কাটলে পূর্ণ অংশই নষ্ট হবে; সাধারণ গোলই যথেষ্ট।
    if (raw.abs() >= 1e11) return value;

    final scaled = double.parse(raw.toStringAsPrecision(12));
    return scaled.roundToDouble() / factor;
  }
}
