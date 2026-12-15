import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/calculator/services/land_calculation_service.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/measurement_builders.dart';

const _service = LandCalculationService();

void main() {
  group('polygonTriangleAreas', () {
    test('দুটি ত্রিভুজ আলাদা আলাদা ক্ষেত্রফল দেয়', () {
      final areas = _service.polygonTriangleAreas(
        measurement: shape(LandShape.polygon, [
          '3', '4', '5', // ৬
          '6', '8', '10', // ২৪
        ]),
        method: MeasurementMethod.feet,
      );

      expect(areas, hasLength(2));
      expect(areas[0], closeTo(6, 1e-9));
      expect(areas[1], closeTo(24, 1e-9));
    });

    test('যোগফল calculateShapeArea-এর সমান', () {
      final polygon = shape(LandShape.polygon, ['3', '4', '5', '3', '4', '5']);
      final areas = _service.polygonTriangleAreas(
        measurement: polygon,
        method: MeasurementMethod.feet,
      );
      final total = _service.calculateShapeArea(
        measurement: polygon,
        method: MeasurementMethod.feet,
      );

      expect(areas.fold<double>(0, (a, b) => a + b), closeTo(total, 1e-9));
    });

    test('৩-এর গুণিতক না হলে FormatException', () {
      expect(
        () => _service.polygonTriangleAreas(
          measurement: shape(LandShape.polygon, ['3', '4']),
          method: MeasurementMethod.feet,
        ),
        throwsFormatException,
      );
    });
  });
}
