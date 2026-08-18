import 'dart:math' as math;

import '../models/calculation_result.dart';
import '../models/land_shape.dart';
import '../models/land_shape_measurement.dart';
import '../models/measurement_input.dart';
import '../models/measurement_input_group.dart';
import '../models/measurement_method.dart';

class LandCalculationService {
  const LandCalculationService();

  // =========================================================
  // Bangladesh Land Conversion
  // =========================================================

  // 1 বিঘা = 20 কাঠা
  // 1 বিঘা = 33 শতক
  // 1 শতক = 435.6 square feet
  static const double squareFeetPerShotok = 435.6;
  static const double shotokPerBigha = 33.0;
  static const double kathaPerBigha = 20.0;

  // =========================================================
  // Main Calculation
  // =========================================================

  CalculationResult calculate({
    required MeasurementMethod method,
    required LandShapeMeasurement measurement,
  }) {
    if (measurement.groups.isEmpty) {
      throw const FormatException(
        'জমির মাপের তথ্য পাওয়া যায়নি।',
      );
    }

    final squareFeet = _calculateSquareFeet(
      method: method,
      measurement: measurement,
    );

    if (squareFeet <= 0) {
      throw const FormatException(
        'সঠিক জমির মাপ দিন।',
      );
    }

    return _buildResult(squareFeet);
  }

  // =========================================================
  // Shape Calculation
  // =========================================================

  double _calculateSquareFeet({
    required MeasurementMethod method,
    required LandShapeMeasurement measurement,
  }) {
    switch (measurement.shape) {
    // -------------------------------------------------------
    // Rectangle
    // -------------------------------------------------------

      case LandShape.rectangle:
        return _rectangle(
          method: method,
          lengthGroup: measurement.groups[0],
          widthGroup: measurement.groups[1],
        );

    // -------------------------------------------------------
    // Square
    // -------------------------------------------------------

      case LandShape.square:
        return _square(
          method: method,
          sideGroup: measurement.groups[0],
        );

    // -------------------------------------------------------
    // Triangle
    // -------------------------------------------------------

      case LandShape.triangle:
        return _triangle(
          method: method,
          baseGroup: measurement.groups[0],
          heightGroup: measurement.groups[1],
        );

    // -------------------------------------------------------
    // Trapezium
    // -------------------------------------------------------

      case LandShape.trapezium:
        return _trapezium(
          method: method,
          firstBaseGroup: measurement.groups[0],
          secondBaseGroup: measurement.groups[1],
          heightGroup: measurement.groups[2],
        );

    // -------------------------------------------------------
    // Circle
    // -------------------------------------------------------

      case LandShape.circle:
        return _circle(
          method: method,
          radiusGroup: measurement.groups[0],
        );

    // -------------------------------------------------------
    // Polygon
    // -------------------------------------------------------

      case LandShape.polygon:
        throw const FormatException(
          'অনিয়মিত/বহুভুজের হিসাবের জন্য আলাদা অংশের মাপ প্রয়োজন।',
        );
    }
  }

  // =========================================================
  // Rectangle
  // =========================================================

  double _rectangle({
    required MeasurementMethod method,
    required MeasurementInputGroup lengthGroup,
    required MeasurementInputGroup widthGroup,
  }) {
    final lengths = _inputValues(
      method,
      lengthGroup.inputs,
    );

    final widths = _inputValues(
      method,
      widthGroup.inputs,
    );

    if (lengths.isEmpty || widths.isEmpty) {
      throw const FormatException(
        'দৈর্ঘ্য ও প্রস্থের মাপ দিন।',
      );
    }

    // একাধিক মাপ থাকলে 각각ের 대응 area যোগ
    //
    // 예:
    // length = [20, 30]
    // width  = [10, 15]
    //
    // area = 20×10 + 30×15
    //
    // যদি একটি মাত্র width থাকে:
    // [20, 30] × [10]
    // => 20×10 + 30×10

    return _multiplyGroups(
      lengths,
      widths,
    );
  }

  // =========================================================
  // Square
  // =========================================================

  double _square({
    required MeasurementMethod method,
    required MeasurementInputGroup sideGroup,
  }) {
    final sides = _inputValues(
      method,
      sideGroup.inputs,
    );

    if (sides.isEmpty) {
      throw const FormatException(
        'বর্গক্ষেত্রের এক পাশের মাপ দিন।',
      );
    }

    // একাধিক অংশ থাকলে প্রতিটি অংশের square area যোগ হবে।
    return sides.fold<double>(
      0,
          (total, side) => total + (side * side),
    );
  }

  // =========================================================
  // Triangle
  // =========================================================

  double _triangle({
    required MeasurementMethod method,
    required MeasurementInputGroup baseGroup,
    required MeasurementInputGroup heightGroup,
  }) {
    final bases = _inputValues(
      method,
      baseGroup.inputs,
    );

    final heights = _inputValues(
      method,
      heightGroup.inputs,
    );

    if (bases.isEmpty || heights.isEmpty) {
      throw const FormatException(
        'ভূমি ও উচ্চতার মাপ দিন।',
      );
    }

    return _multiplyGroups(
      bases,
      heights,
      multiplier: 0.5,
    );
  }

  // =========================================================
  // Trapezium
  // =========================================================

  double _trapezium({
    required MeasurementMethod method,
    required MeasurementInputGroup firstBaseGroup,
    required MeasurementInputGroup secondBaseGroup,
    required MeasurementInputGroup heightGroup,
  }) {
    final firstBases = _inputValues(
      method,
      firstBaseGroup.inputs,
    );

    final secondBases = _inputValues(
      method,
      secondBaseGroup.inputs,
    );

    final heights = _inputValues(
      method,
      heightGroup.inputs,
    );

    if (firstBases.isEmpty ||
        secondBases.isEmpty ||
        heights.isEmpty) {
      throw const FormatException(
        'ট্রাপিজিয়ামের সব মাপ দিন।',
      );
    }

    final count = math.max(
      firstBases.length,
      math.max(
        secondBases.length,
        heights.length,
      ),
    );

    double total = 0;

    for (int i = 0; i < count; i++) {
      final a = _valueAt(
        firstBases,
        i,
      );

      final b = _valueAt(
        secondBases,
        i,
      );

      final h = _valueAt(
        heights,
        i,
      );

      total += ((a + b) * h) / 2;
    }

    return total;
  }

  // =========================================================
  // Circle
  // =========================================================

  double _circle({
    required MeasurementMethod method,
    required MeasurementInputGroup radiusGroup,
  }) {
    final radii = _inputValues(
      method,
      radiusGroup.inputs,
    );

    if (radii.isEmpty) {
      throw const FormatException(
        'বৃত্তের ব্যাসার্ধের মাপ দিন।',
      );
    }

    return radii.fold<double>(
      0,
          (total, radius) {
        return total +
            (math.pi * radius * radius);
      },
    );
  }

  // =========================================================
  // Convert Inputs → Feet
  // =========================================================

  List<double> _inputValues(MeasurementMethod method,
      List<MeasurementInput> inputs,) {
    final values = <double>[];

    for (final input in inputs) {
      if (input.isEmpty) {
        continue;
      }

      final feet = input.toFeet(method);

      if (feet <= 0) {
        continue;
      }

      values.add(feet);
    }

    return values;
  }

  // =========================================================
  // Multiply Groups
  // =========================================================

  double _multiplyGroups(List<double> first,
      List<double> second, {
        double multiplier = 1,
      }) {
    final count = math.max(
      first.length,
      second.length,
    );

    double total = 0;

    for (int i = 0; i < count; i++) {
      final a = _valueAt(
        first,
        i,
      );

      final b = _valueAt(
        second,
        i,
      );

      total += a * b * multiplier;
    }

    return total;
  }

  // =========================================================
  // Get Value
  // =========================================================

  double _valueAt(List<double> values,
      int index,
      ) {
    if (values.isEmpty) {
      return 0;
    }

    if (index < values.length) {
      return values[index];
    }

    // একটি মাপ থাকলে সেটি পরবর্তী অংশেও ব্যবহার হবে।
    if (values.length == 1) {
      return values.first;
    }

    return 0;
  }

  // =========================================================
  // Result
  // =========================================================

  CalculationResult _buildResult(double squareFeet,) {
    final shotok =
        squareFeet / squareFeetPerShotok;

    final bigha =
        shotok / shotokPerBigha;

    final katha =
        bigha * kathaPerBigha;

    return CalculationResult(
      squareFeet: squareFeet,
      bigha: bigha,
      katha: katha,
      shotok: shotok,
    );
  }
}