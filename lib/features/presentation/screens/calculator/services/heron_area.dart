import 'dart:math' as math;

/// তিন বাহুর মাপ থেকে ত্রিভুজের ক্ষেত্রফল (হেরনের সূত্র)।
///
/// বাহু তিনটি একই এককে (ফুট) হতে হবে। ত্রিভুজ তৈরি না হলে [FormatException]।
double heronArea(double a, double b, double c) {
  // ত্রিভুজ অসমতা: যেকোনো দুই বাহুর যোগফল তৃতীয়টির চেয়ে বড় হতে হবে।
  if (a + b <= c || a + c <= b || b + c <= a) {
    throw const FormatException(
      'আইল ও কর্ণের মাপ দিয়ে বৈধ ত্রিভুজ তৈরি হচ্ছে না। '
      'মাপগুলো যাচাই করুন।',
    );
  }

  final s = (a + b + c) / 2;
  final value = s * (s - a) * (s - b) * (s - c);

  if (value <= 0) {
    throw const FormatException(
      'প্রদত্ত মাপ দিয়ে ক্ষেত্রফল নির্ণয় করা যাচ্ছে না।',
    );
  }

  return math.sqrt(value);
}
