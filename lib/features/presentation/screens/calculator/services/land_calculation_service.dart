import 'dart:math' as math;

import 'package:digital_amin/core/constants/land_constants.dart';

import '../models/calculation_result.dart';
import '../models/land_shape.dart';
import '../models/land_shape_measurement.dart';
import '../models/measurement_input.dart';
import '../models/measurement_input_group.dart';
import '../models/measurement_method.dart';

class LandCalculationService {
  const LandCalculationService();

  // =========================================================
  // Public API
  // =========================================================

  /// পুরোনো Rectangle-based calculation API।
  ///
  /// Length × Width calculation-এর জন্য backward compatible।
  CalculationResult calculate({
    required MeasurementMethod method,
    required List<MeasurementInput> lengthInputs,
    required List<MeasurementInput> widthInputs,
  }) {
    final measurement = LandShapeMeasurement(
      shape: LandShape.rectangle,
      groups: [
        MeasurementInputGroup(title: 'দৈর্ঘ্য', inputs: lengthInputs),
        MeasurementInputGroup(title: 'প্রস্থ', inputs: widthInputs),
      ],
    );

    return _createResult(
      calculateShapeArea(measurement: measurement, method: method),
    );
  }

  /// একটি নির্দিষ্ট shape-এর area বের করে।
  double calculateShapeArea({
    required LandShapeMeasurement measurement,
    required MeasurementMethod method,
  }) {
    if (measurement.groups.isEmpty) {
      throw const FormatException('জমির মাপ দিন।');
    }

    switch (measurement.shape) {
      case LandShape.rectangle:
        return _rectangle(measurement, method);

      case LandShape.square:
        return _square(measurement, method);

      case LandShape.triangle:
        return _triangle(measurement, method);

      case LandShape.trapezium:
        return _trapezium(measurement, method);

      case LandShape.circle:
        return _circle(measurement, method);

      case LandShape.polygon:
        return _polygon(measurement, method);
    }
  }

  /// একাধিক অংশের area যোগ করে final result তৈরি করে।
  CalculationResult calculateAll({
    required MeasurementMethod method,
    required List<LandShapeMeasurement> measurements,
  }) {
    if (measurements.isEmpty) {
      throw const FormatException('কমপক্ষে একটি জমির অংশের মাপ দিন।');
    }

    double totalSquareFeet = 0;

    for (final measurement in measurements) {
      totalSquareFeet += calculateShapeArea(
        measurement: measurement,
        method: method,
      );
    }

    if (totalSquareFeet <= 0) {
      throw const FormatException('সঠিক জমির মাপ দিন।');
    }

    return _createResult(totalSquareFeet);
  }

  // =========================================================
  // Rectangle
  // =========================================================

  double _rectangle(
    LandShapeMeasurement measurement,
    MeasurementMethod method,
  ) {
    /*
   * Rectangle-এর দুই ধরনের input support করা হচ্ছে:
   *
   * 1. সাধারণ:
   *    এক বা একাধিক দৈর্ঘ্য + এক বা একাধিক প্রস্থ
   *
   *    হিসাব:
   *    গড় দৈর্ঘ্য × গড় প্রস্থ
   *
   * 2. বাস্তব জমির মাপ:
   *    উত্তর + পূর্ব + দক্ষিণ + পশ্চিম + কর্ণ
   *
   *    ৫টি group থাকলে triangle decomposition ব্যবহার করা হবে।
   */

    // -------------------------------------------------------
    // Standard Rectangle: Length × Width
    // -------------------------------------------------------

    if (measurement.groups.length == 2) {
      final lengthGroup = _group(measurement, 0, 'দৈর্ঘ্য');

      final widthGroup = _group(measurement, 1, 'প্রস্থ');

      final lengths = lengthGroup.inputs;
      final widths = widthGroup.inputs;

      // অন্তত একটি দৈর্ঘ্য থাকতে হবে।
      if (lengths.isEmpty) {
        throw const FormatException('কমপক্ষে একটি দৈর্ঘ্য দিন।');
      }

      // অন্তত একটি প্রস্থ থাকতে হবে।
      if (widths.isEmpty) {
        throw const FormatException('কমপক্ষে একটি প্রস্থ দিন।');
      }

      // -------------------------------------------------------
      // সব দৈর্ঘ্য Feet-এ convert করে Average বের করা
      // -------------------------------------------------------

      double totalLength = 0;

      for (int i = 0; i < lengths.length; i++) {
        final length = _inputToFeet(lengths[i], method);

        _validatePositive(length, 'দৈর্ঘ্য ${i + 1}');

        totalLength += length;
      }

      final averageLength = totalLength / lengths.length;

      // -------------------------------------------------------
      // সব প্রস্থ Feet-এ convert করে Average বের করা
      // -------------------------------------------------------

      double totalWidth = 0;

      for (int i = 0; i < widths.length; i++) {
        final width = _inputToFeet(widths[i], method);

        _validatePositive(width, 'প্রস্থ ${i + 1}');

        totalWidth += width;
      }

      final averageWidth = totalWidth / widths.length;

      // -------------------------------------------------------
      // Final Rectangle Area
      // -------------------------------------------------------

      final totalArea = averageLength * averageWidth;

      if (totalArea <= 0) {
        throw const FormatException('সঠিক দৈর্ঘ্য ও প্রস্থের মাপ দিন।');
      }

      return totalArea;
    }

    // -------------------------------------------------------
    // Real Land Measurement
    // -------------------------------------------------------

    if (measurement.groups.length == 5) {
      return _rectangleByFourSidesAndDiagonal(measurement, method);
    }

    throw const FormatException(
      'আয়তক্ষেত্রের জন্য সঠিক measurement method নির্বাচন করুন।',
    );
  }

  // =========================================================
  // Rectangle - Four Sides + Diagonal
  // =========================================================

  double _rectangleByFourSidesAndDiagonal(
    LandShapeMeasurement measurement,
    MeasurementMethod method,
  ) {
    final northGroup = _group(measurement, 0, 'উত্তর আইল');

    final eastGroup = _group(measurement, 1, 'পূর্ব আইল');

    final southGroup = _group(measurement, 2, 'দক্ষিণ আইল');

    final westGroup = _group(measurement, 3, 'পশ্চিম আইল');

    final diagonalGroup = _group(measurement, 4, 'কর্ণ');

    final north = _sumInputs(northGroup.inputs, method);

    final east = _sumInputs(eastGroup.inputs, method);

    final south = _sumInputs(southGroup.inputs, method);

    final west = _sumInputs(westGroup.inputs, method);

    final diagonal = _sumInputs(diagonalGroup.inputs, method);

    _validatePositive(north, 'উত্তর আইল');
    _validatePositive(east, 'পূর্ব আইল');
    _validatePositive(south, 'দক্ষিণ আইল');
    _validatePositive(west, 'পশ্চিম আইল');
    _validatePositive(diagonal, 'কর্ণ');

    /*
     * Diagonal দিয়ে quadrilateral-কে দুইটি triangle-এ ভাগ করছি।
     *
     * Triangle 1:
     * উত্তর + পূর্ব + কর্ণ
     *
     * Triangle 2:
     * দক্ষিণ + পশ্চিম + কর্ণ
     *
     * Area = Triangle 1 + Triangle 2
     */

    final firstTriangleArea = _heronArea(north, east, diagonal);

    final secondTriangleArea = _heronArea(south, west, diagonal);

    final totalArea = firstTriangleArea + secondTriangleArea;

    if (totalArea <= 0) {
      throw const FormatException(
        'প্রদত্ত আইল ও কর্ণের মাপ দিয়ে বৈধ জমির ক্ষেত্রফল নির্ণয় করা যাচ্ছে না।',
      );
    }

    return totalArea;
  }

  // =========================================================
  // Heron's Formula
  // =========================================================

  double _heronArea(double a, double b, double c) {
    /*
     * Triangle inequality:
     *
     * a + b > c
     * a + c > b
     * b + c > a
     */

    if (a + b <= c || a + c <= b || b + c <= a) {
      throw const FormatException(
        'আইল ও কর্ণের মাপ দিয়ে বৈধ ত্রিভুজ তৈরি হচ্ছে না। '
        'মাপগুলো যাচাই করুন।',
      );
    }

    final semiPerimeter = (a + b + c) / 2;

    final value =
        semiPerimeter *
        (semiPerimeter - a) *
        (semiPerimeter - b) *
        (semiPerimeter - c);

    if (value <= 0) {
      throw const FormatException(
        'প্রদত্ত মাপ দিয়ে ক্ষেত্রফল নির্ণয় করা যাচ্ছে না।',
      );
    }

    return math.sqrt(value);
  }

  // =========================================================
  // Square
  // =========================================================

  double _square(LandShapeMeasurement measurement, MeasurementMethod method) {
    final sideGroup = _group(measurement, 0, 'এক পাশ');

    final side = _sumInputs(sideGroup.inputs, method);

    _validatePositive(side, 'এক পাশ');

    return side * side;
  }

  // =========================================================
  // Triangle
  // =========================================================

  double _triangle(LandShapeMeasurement measurement, MeasurementMethod method) {
    // =======================================================
    // Triangle: Base + Height
    // =======================================================

    if (measurement.groups.length == 2) {
      final baseGroup = _group(measurement, 0, 'ভূমি');

      final heightGroup = _group(measurement, 1, 'উচ্চতা');

      final base = _sumInputs(baseGroup.inputs, method);

      final height = _sumInputs(heightGroup.inputs, method);

      _validatePositive(base, 'ভূমি');

      _validatePositive(height, 'উচ্চতা');

      return (base * height) / 2;
    }

    // =======================================================
    // Triangle: Three Sides / Heron's Formula
    // =======================================================

    if (measurement.groups.length == 3) {
      final firstSideGroup = _group(measurement, 0, 'বাহু ১');

      final secondSideGroup = _group(measurement, 1, 'বাহু ২');

      final thirdSideGroup = _group(measurement, 2, 'বাহু ৩');

      final firstSide = _sumInputs(firstSideGroup.inputs, method);

      final secondSide = _sumInputs(secondSideGroup.inputs, method);

      final thirdSide = _sumInputs(thirdSideGroup.inputs, method);

      _validatePositive(firstSide, 'বাহু ১');

      _validatePositive(secondSide, 'বাহু ২');

      _validatePositive(thirdSide, 'বাহু ৩');

      return _heronArea(firstSide, secondSide, thirdSide);
    }

    throw const FormatException('Triangle-এর সঠিক মাপ দিন।');
  }

  // =========================================================
  // Trapezium
  // =========================================================

  double _trapezium(
    LandShapeMeasurement measurement,
    MeasurementMethod method,
  ) {
    final firstBaseGroup = _group(measurement, 0, 'প্রথম সমান্তরাল বাহু');

    final secondBaseGroup = _group(measurement, 1, 'দ্বিতীয় সমান্তরাল বাহু');

    final heightGroup = _group(measurement, 2, 'উচ্চতা');

    final firstBase = _sumInputs(firstBaseGroup.inputs, method);

    final secondBase = _sumInputs(secondBaseGroup.inputs, method);

    final height = _sumInputs(heightGroup.inputs, method);

    _validatePositive(firstBase, 'প্রথম সমান্তরাল বাহু');

    _validatePositive(secondBase, 'দ্বিতীয় সমান্তরাল বাহু');

    _validatePositive(height, 'উচ্চতা');

    return ((firstBase + secondBase) * height) / 2;
  }

  // =========================================================
  // Circle
  // =========================================================

  double _circle(LandShapeMeasurement measurement, MeasurementMethod method) {
    final radiusGroup = _group(measurement, 0, 'ব্যাসার্ধ');

    final radius = _sumInputs(radiusGroup.inputs, method);

    _validatePositive(radius, 'ব্যাসার্ধ');

    return math.pi * radius * radius;
  }

  // =========================================================
  // Polygon / Irregular
  // =========================================================

  double _polygon(LandShapeMeasurement measurement, MeasurementMethod method) {
    final areas = polygonTriangleAreas(measurement: measurement, method: method);
    return areas.fold<double>(0, (sum, area) => sum + area);
  }

  /// অনিয়মিত জমির প্রতিটি ত্রিভুজের ক্ষেত্রফল (বর্গফুট), ত্রিভুজের ক্রমে।
  ///
  /// অনিয়মিত জমিকে কর্ণ টেনে ত্রিভুজে ভাগ করা হয়। প্রতিটি ত্রিভুজের ৩টি বাহু
  /// (৩টি group) থাকে এবং হেরনের সূত্রে ক্ষেত্রফল বের হয়। মাপ ভুল হলে
  /// [FormatException] দেয়।
  List<double> polygonTriangleAreas({
    required LandShapeMeasurement measurement,
    required MeasurementMethod method,
  }) {
    final groupCount = measurement.groups.length;

    if (groupCount < 3 || groupCount % 3 != 0) {
      throw const FormatException(
        'অনিয়মিত জমির প্রতিটি ত্রিভুজের ৩টি বাহুর মাপ দিন।',
      );
    }

    final areas = <double>[];

    for (int start = 0; start < groupCount; start += 3) {
      final number = start ~/ 3 + 1;
      final sides = <double>[];

      for (int side = 0; side < 3; side++) {
        final title = 'ত্রিভুজ $number-এর বাহু ${side + 1}';
        final group = _group(measurement, start + side, title);
        final value = _sumInputs(group.inputs, method);
        _validatePositive(value, title);
        sides.add(value);
      }

      try {
        areas.add(_heronArea(sides[0], sides[1], sides[2]));
      } on FormatException catch (error) {
        throw FormatException('ত্রিভুজ $number: ${error.message}');
      }
    }

    return areas;
  }

  // =========================================================
  // Input Conversion
  // =========================================================

  double _sumInputs(List<MeasurementInput> inputs, MeasurementMethod method) {
    if (inputs.isEmpty) {
      throw const FormatException('মাপের ঘর খালি রাখা যাবে না।');
    }

    double total = 0;

    for (final input in inputs) {
      total += _inputToFeet(input, method);
    }

    return total;
  }

  // =========================================================
  // MeasurementInput → Feet
  // =========================================================

  double _inputToFeet(MeasurementInput input, MeasurementMethod method) {
    return input.toFeet(method);
  }

  // =========================================================
  // Group
  // =========================================================

  MeasurementInputGroup _group(
    LandShapeMeasurement measurement,
    int index,
    String title,
  ) {
    if (index >= measurement.groups.length) {
      throw FormatException('$title-এর মাপ পাওয়া যায়নি।');
    }

    return measurement.groups[index];
  }

  // =========================================================
  // Validation
  // =========================================================

  void _validatePositive(double value, String field) {
    if (value <= 0) {
      throw FormatException('$field-এর মাপ দিন।');
    }
  }

  // =========================================================
  // Result
  // =========================================================

  CalculationResult _createResult(double squareFeet) {
    if (squareFeet <= 0) {
      throw const FormatException('সঠিক জমির মাপ দিন।');
    }

    return CalculationResult(
      squareFeet: squareFeet,
      bigha: squareFeet / LandConstants.squareFeetPerBigha,
      katha: squareFeet / LandConstants.squareFeetPerKatha,
      shotok: squareFeet / LandConstants.squareFeetPerShotok,
    );
  }
}
