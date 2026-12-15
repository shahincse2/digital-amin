import 'dart:math' as math;

import 'heron_area.dart';
import 'shape_inputs.dart';

/// সহজ আকৃতির ক্ষেত্রফল (বর্গফুট): বর্গ, ত্রিভুজ, ট্রাপিজিয়াম, বৃত্ত।
abstract final class BasicShapeAreas {
  static double square(ShapeInputs inputs) {
    final side = inputs.positive(0, 'এক পাশ');
    return side * side;
  }

  /// দুই group হলে ভূমি + উচ্চতা, তিন group হলে তিন বাহু (হেরন)।
  static double triangle(ShapeInputs inputs) {
    switch (inputs.groupCount) {
      case 2:
        final base = inputs.positive(0, 'ভূমি');
        final height = inputs.positive(1, 'উচ্চতা');
        return base * height / 2;
      case 3:
        final first = inputs.positive(0, 'বাহু ১');
        final second = inputs.positive(1, 'বাহু ২');
        final third = inputs.positive(2, 'বাহু ৩');
        return heronArea(first, second, third);
    }
    throw const FormatException('Triangle-এর সঠিক মাপ দিন।');
  }

  static double trapezium(ShapeInputs inputs) {
    final firstBase = inputs.positive(0, 'প্রথম সমান্তরাল বাহু');
    final secondBase = inputs.positive(1, 'দ্বিতীয় সমান্তরাল বাহু');
    final height = inputs.positive(2, 'উচ্চতা');
    return (firstBase + secondBase) * height / 2;
  }

  static double circle(ShapeInputs inputs) {
    final radius = inputs.positive(0, 'ব্যাসার্ধ');
    return math.pi * radius * radius;
  }
}
