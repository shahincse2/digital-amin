import 'dart:math' as math;

import 'package:digital_amin/core/l10n/app_l10n.dart';

/// তিন বাহুর মাপ থেকে ত্রিভুজের ক্ষেত্রফল (হেরনের সূত্র)।
///
/// বাহু তিনটি একই এককে (ফুট) হতে হবে। ত্রিভুজ তৈরি না হলে [FormatException]।
double heronArea(double a, double b, double c) {
  // ত্রিভুজ অসমতা: যেকোনো দুই বাহুর যোগফল তৃতীয়টির চেয়ে বড় হতে হবে।
  if (a + b <= c || a + c <= b || b + c <= a) {
    throw FormatException(appL10n.errTriangleSides);
  }

  final s = (a + b + c) / 2;
  final value = s * (s - a) * (s - b) * (s - c);

  if (value <= 0) {
    throw FormatException(appL10n.errAreaFailed);
  }

  return math.sqrt(value);
}
