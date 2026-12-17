import '../models/group_title.dart';
import 'dart:math' as math;

import 'package:digital_amin/core/l10n/app_l10n.dart';

import 'heron_area.dart';
import 'shape_inputs.dart';

/// সহজ আকৃতির ক্ষেত্রফল (বর্গফুট): বর্গ, ত্রিভুজ, ট্রাপিজিয়াম, বৃত্ত।
abstract final class BasicShapeAreas {
  static double square(ShapeInputs inputs) {
    final side = inputs.positive(0, GroupTitle.side);
    return side * side;
  }

  /// দুই group হলে ভূমি + উচ্চতা, তিন group হলে তিন বাহু (হেরন)।
  static double triangle(ShapeInputs inputs) {
    switch (inputs.groupCount) {
      case 2:
        final base = inputs.positive(0, GroupTitle.base);
        final height = inputs.positive(1, GroupTitle.height);
        return base * height / 2;
      case 3:
        final first = inputs.positive(0, GroupTitle.side1);
        final second = inputs.positive(1, GroupTitle.side2);
        final third = inputs.positive(2, GroupTitle.side3);
        return heronArea(first, second, third);
    }
    throw FormatException(appL10n.errTriangleInvalid);
  }

  static double trapezium(ShapeInputs inputs) {
    final firstBase = inputs.positive(0, GroupTitle.parallel1);
    final secondBase = inputs.positive(1, GroupTitle.parallel2);
    final height = inputs.positive(2, GroupTitle.height);
    return (firstBase + secondBase) * height / 2;
  }

  static double circle(ShapeInputs inputs) {
    final radius = inputs.positive(0, GroupTitle.radius);
    return math.pi * radius * radius;
  }
}
