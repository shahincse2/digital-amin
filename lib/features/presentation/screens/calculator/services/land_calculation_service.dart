import '../models/group_title.dart';
import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/core/constants/land_constants.dart';
import 'package:digital_amin/core/constants/land_unit_system.dart';

import '../models/calculation_result.dart';
import '../models/land_shape.dart';
import '../models/land_shape_measurement.dart';
import '../models/measurement_input.dart';
import '../models/measurement_input_group.dart';
import '../models/measurement_method.dart';
import 'basic_shape_areas.dart';
import 'composite_shape_areas.dart';
import 'shape_inputs.dart';

/// জমির ক্ষেত্রফল হিসাবের প্রবেশদ্বার। সব ভুল মাপে বাংলা বার্তাসহ
/// [FormatException] দেয়। আকৃতিভিত্তিক সূত্র আলাদা ফাইলে:
/// [BasicShapeAreas], [CompositeShapeAreas]।
class LandCalculationService {
  const LandCalculationService({this.units = LandUnitSystem.standard});

  /// বিঘা ও কাঠার সংজ্ঞা (সেটিংস থেকে)।
  final LandUnitSystem units;

  /// পুরোনো আয়তক্ষেত্র (দৈর্ঘ্য × প্রস্থ) API।
  CalculationResult calculate({
    required MeasurementMethod method,
    required List<MeasurementInput> lengthInputs,
    required List<MeasurementInput> widthInputs,
  }) {
    final measurement = LandShapeMeasurement(
      shape: LandShape.rectangle,
      groups: [
        MeasurementInputGroup(title: GroupTitle.length, inputs: lengthInputs),
        MeasurementInputGroup(title: GroupTitle.width, inputs: widthInputs),
      ],
    );

    return _createResult(
      calculateShapeArea(measurement: measurement, method: method),
    );
  }

  /// একটি অংশের ক্ষেত্রফল (বর্গফুট)।
  double calculateShapeArea({
    required LandShapeMeasurement measurement,
    required MeasurementMethod method,
  }) {
    if (measurement.groups.isEmpty) {
      throw FormatException(appL10n.errEnterLand);
    }

    final inputs = ShapeInputs(measurement, method);

    switch (measurement.shape) {
      case LandShape.rectangle:
        return CompositeShapeAreas.rectangle(inputs);
      case LandShape.square:
        return BasicShapeAreas.square(inputs);
      case LandShape.triangle:
        return BasicShapeAreas.triangle(inputs);
      case LandShape.trapezium:
        return BasicShapeAreas.trapezium(inputs);
      case LandShape.circle:
        return BasicShapeAreas.circle(inputs);
      case LandShape.polygon:
        return polygonTriangleAreas(
          measurement: measurement,
          method: method,
        ).fold<double>(0, (sum, area) => sum + area);
    }
  }

  /// অনিয়মিত জমির প্রতিটি ত্রিভুজের ক্ষেত্রফল (বর্গফুট), ত্রিভুজের ক্রমে।
  List<double> polygonTriangleAreas({
    required LandShapeMeasurement measurement,
    required MeasurementMethod method,
  }) {
    return CompositeShapeAreas.polygonTriangles(
      ShapeInputs(measurement, method),
    );
  }

  /// সব অংশের ক্ষেত্রফল যোগ করে চূড়ান্ত ফলাফল।
  CalculationResult calculateAll({
    required MeasurementMethod method,
    required List<LandShapeMeasurement> measurements,
  }) {
    if (measurements.isEmpty) {
      throw FormatException(appL10n.errEnterOnePart);
    }

    var totalSquareFeet = 0.0;
    for (final measurement in measurements) {
      totalSquareFeet += calculateShapeArea(
        measurement: measurement,
        method: method,
      );
    }

    return _createResult(totalSquareFeet);
  }

  CalculationResult _createResult(double squareFeet) {
    if (squareFeet <= 0) {
      throw FormatException(appL10n.errInvalidArea);
    }

    return CalculationResult(
      squareFeet: squareFeet,
      bigha: squareFeet / units.squareFeetPerBigha,
      katha: squareFeet / units.squareFeetPerKatha,
      shotok: squareFeet / LandConstants.squareFeetPerShotok,
    );
  }
}
