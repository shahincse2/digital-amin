import 'land_shape.dart';
import 'measurement_input_group.dart';

class LandShapeMeasurement {
  const LandShapeMeasurement({
    required this.shape,
    required this.groups,
  });

  final LandShape shape;

  final List<MeasurementInputGroup> groups;

  bool get hasInput {
    for (final group in groups) {
      for (final input in group.inputs) {
        if (!input.isEmpty) {
          return true;
        }
      }
    }

    return false;
  }
}