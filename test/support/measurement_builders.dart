import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape_measurement.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_input.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_input_group.dart';

/// টেস্টের জন্য একটি ইনপুট ঘর বানায়।
MeasurementInput input(
  String primary, {
  String secondary = '',
  String inch = '',
}) {
  return MeasurementInput()
    ..primaryController.text = primary
    ..secondaryController.text = secondary
    ..inchController.text = inch;
}

/// প্রতিটি group-এ একটি করে মান দিয়ে আকৃতি বানায়। যেমন `shape(LandShape.square, ['20'])`।
LandShapeMeasurement shape(LandShape kind, List<String> values) {
  return LandShapeMeasurement(
    shape: kind,
    groups: [
      for (final value in values)
        MeasurementInputGroup(title: 'মাপ', inputs: [input(value)]),
    ],
  );
}
