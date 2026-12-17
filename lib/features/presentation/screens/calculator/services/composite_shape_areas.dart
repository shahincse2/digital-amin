import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/core/utils/digit_style.dart';

import '../models/group_title.dart';
import '../models/measurement_input.dart';
import '../models/measurement_method.dart';
import 'heron_area.dart';
import 'shape_inputs.dart';

/// একাধিক মাপ বা ত্রিভুজে ভাগ করে বের করা ক্ষেত্রফল (বর্গফুট):
/// আয়তক্ষেত্র (দুই মোড) ও অনিয়মিত জমি।
abstract final class CompositeShapeAreas {
  /// ২ group = দৈর্ঘ্য × প্রস্থ; ৫ group = চার আইল + কর্ণ।
  static double rectangle(ShapeInputs inputs) {
    switch (inputs.groupCount) {
      case 2:
        return _lengthTimesWidth(inputs);
      case 5:
        return _fourSidesAndDiagonal(inputs);
    }
    throw FormatException(appL10n.errRectangleMode);
  }

  /// গড় দৈর্ঘ্য × গড় প্রস্থ (একাধিক ঘর থাকলে গড় নেওয়া হয়)।
  static double _lengthTimesWidth(ShapeInputs inputs) {
    final length = _average(
      inputs.group(0, GroupTitle.length).inputs,
      inputs.method,
      GroupTitle.display(GroupTitle.length),
    );
    final width = _average(
      inputs.group(1, GroupTitle.width).inputs,
      inputs.method,
      GroupTitle.display(GroupTitle.width),
    );

    final area = length * width;
    if (area <= 0) {
      throw FormatException(appL10n.errLengthWidth);
    }
    return area;
  }

  static double _average(
    List<MeasurementInput> values,
    MeasurementMethod method,
    String label,
  ) {
    if (values.isEmpty) {
      throw FormatException(appL10n.errAtLeastOne(label));
    }

    var total = 0.0;
    for (var i = 0; i < values.length; i++) {
      total += ShapeInputs.requirePositive(
        values[i].toFeet(method),
        appL10n.fieldNumbered(label, '${i + 1}'.localized),
      );
    }
    return total / values.length;
  }

  /// কর্ণ দিয়ে চার বাহুর জমিকে দুই ত্রিভুজে ভাগ করা হয়:
  /// (উত্তর + পূর্ব + কর্ণ) এবং (দক্ষিণ + পশ্চিম + কর্ণ)।
  static double _fourSidesAndDiagonal(ShapeInputs inputs) {
    final north = inputs.positive(0, GroupTitle.north);
    final east = inputs.positive(1, GroupTitle.east);
    final south = inputs.positive(2, GroupTitle.south);
    final west = inputs.positive(3, GroupTitle.west);
    final diagonal = inputs.positive(4, GroupTitle.diagonal);

    final area =
        heronArea(north, east, diagonal) + heronArea(south, west, diagonal);

    if (area <= 0) {
      throw FormatException(appL10n.errBoundaryArea);
    }
    return area;
  }

  /// অনিয়মিত জমির প্রতিটি ত্রিভুজের ক্ষেত্রফল, ত্রিভুজের ক্রমে।
  ///
  /// প্রতিটি ত্রিভুজের ৩টি বাহু (৩টি group)। ভুল মাপে বার্তায় ত্রিভুজের নম্বর থাকে।
  static List<double> polygonTriangles(ShapeInputs inputs) {
    final count = inputs.groupCount;

    if (count < 3 || count % 3 != 0) {
      throw FormatException(appL10n.errPolygonSides);
    }

    return [
      for (var start = 0; start < count; start += 3)
        _triangle(inputs, start, start ~/ 3 + 1),
    ];
  }

  static double _triangle(ShapeInputs inputs, int start, int number) {
    final sides = [
      for (var side = 0; side < 3; side++)
        inputs.positive(
          start + side,
          GroupTitle.triangleSide(number, side + 1),
        ),
    ];

    try {
      return heronArea(sides[0], sides[1], sides[2]);
    } on FormatException catch (error) {
      throw FormatException(
        appL10n.errTrianglePrefix('$number'.localized, error.message),
      );
    }
  }
}
