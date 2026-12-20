import 'package:digital_amin/core/constants/land_unit_system.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/calculator/services/land_calculation_service.dart';
import 'package:digital_amin/features/presentation/screens/converter/models/land_unit.dart';
import 'package:digital_amin/features/presentation/screens/converter/services/land_converter_service.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/measurement_builders.dart';

const _byShotok = LandUnitSystem(
  kani: KaniDefinition.byShotok,
  bigha: BighaDefinition.byShotok,
);

void main() {
  group('হিসাবের ফলাফলে বিঘা/কাঠা', () {
    // ১৪৩৭৪.৮ বর্গফুট = ঠিক ৩৩ শতক; এখানে ১৪৩৭৪.৮ = ১০০ × ১৪৩.৭৪৮
    final measurement = shape(LandShape.rectangle, ['100', '143.748']);

    test('ডিফল্টে প্রায় ০.৯৯৮ বিঘা', () {
      final result = const LandCalculationService().calculateAll(
        method: MeasurementMethod.feet,
        measurements: [measurement],
      );
      expect(result.bigha, closeTo(14374.8 / 14400, 1e-9));
    });

    test('৩৩ শতক বিঘায় ঠিক ১ বিঘা, ৩৩ শতক', () {
      final result = const LandCalculationService(units: _byShotok)
          .calculateAll(
            method: MeasurementMethod.feet,
            measurements: [measurement],
          );
      expect(result.bigha, closeTo(1, 1e-9));
      expect(result.katha, closeTo(20, 1e-9));
      expect(result.shotok, closeTo(33, 1e-9));
    });
  });

  group('একক রূপান্তর', () {
    double convert(LandConverterService service, LandUnit from, LandUnit to) {
      return service
          .convert(value: 1, fromUnit: from)
          .firstWhere((result) => result.unit == to)
          .value;
    }

    test('১ কানি = ১৭,৪২৪ বর্গফুট (শতকভিত্তিক)', () {
      const service = LandConverterService(units: _byShotok);
      expect(
        convert(service, LandUnit.kani, LandUnit.squareFeet),
        closeTo(17424, 1e-9),
      );
      expect(
        convert(service, LandUnit.kani, LandUnit.shotok),
        closeTo(40, 1e-9),
      );
    });

    test('১ বিঘা = ৩৩ শতক (শতকভিত্তিক)', () {
      const service = LandConverterService(units: _byShotok);
      expect(
        convert(service, LandUnit.bigha, LandUnit.shotok),
        closeTo(33, 1e-9),
      );
      expect(
        convert(service, LandUnit.bigha, LandUnit.katha),
        closeTo(20, 1e-9),
      );
    });

    test('ডিফল্টে ১ বিঘা = ১৪,৪০০', () {
      const service = LandConverterService();
      expect(convert(service, LandUnit.bigha, LandUnit.squareFeet), 14400);
    });
  });
}
