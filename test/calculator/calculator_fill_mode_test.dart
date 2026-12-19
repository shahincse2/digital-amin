import 'package:digital_amin/core/storage/preferences_provider.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape_measurement.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/target_area_unit.dart';
import 'package:digital_amin/features/presentation/screens/calculator/providers/calculator_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/measurement_builders.dart';

/// ঘরের মাপ ফুটে (ফুট + ইঞ্চি মিলিয়ে; অঙ্ক বাংলা বা ইংরেজি যাই হোক)।
double _feet(LandShapeMeasurement part, int group) =>
    part.groups[group].inputs.first.toFeet(MeasurementMethod.feet);

void main() {
  late ProviderContainer container;
  late CalculatorScopeId scope;

  CalculatorController controller() =>
      container.read(calculatorControllerProvider(scope).notifier);

  setUp(() async {
    currentDigitStyle = DigitStyle.english;
    addTearDown(() => currentDigitStyle = DigitStyle.bangla);

    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
    );
    scope = CalculatorScopeId();
    container.listen(calculatorControllerProvider(scope), (_, _) {});
  });

  tearDown(() => container.dispose());

  test('"মোট জমি থেকে মাপ" মোডে ৫ শতক ও ৬৮ ফুট দিলে প্রস্থ বসে', () {
    final id = container
        .read(calculatorControllerProvider(scope))
        .parts
        .first
        .id;
    final measurement = shape(LandShape.rectangle, ['68', '']);

    controller().updateMeasurement(id, measurement);
    controller().setFillMode(enabled: true);
    controller().setTargetText('5');

    expect(_feet(measurement, 1), closeTo(32.03, 0.01));
  });

  test('একক বদলালে (কাঠা) প্রস্থ নতুন করে হিসাব হয়', () {
    final id = container
        .read(calculatorControllerProvider(scope))
        .parts
        .first
        .id;
    final measurement = shape(LandShape.rectangle, ['68', '']);

    controller().updateMeasurement(id, measurement);
    controller().setFillMode(enabled: true);
    controller().selectTargetUnit(TargetAreaUnit.katha);
    controller().setTargetText('3'); // ৩ কাঠা = ২১৬০ বর্গফুট

    expect(_feet(measurement, 1), closeTo(31.76, 0.01));
  });

  test('সাধারণ মোডে কিছু ভরে না', () {
    final id = container
        .read(calculatorControllerProvider(scope))
        .parts
        .first
        .id;
    final measurement = shape(LandShape.rectangle, ['68', '']);

    controller().updateMeasurement(id, measurement);
    controller().setTargetText('5');

    expect(measurement.groups[1].inputs.first.primaryController.text, '');
  });

  test('মোড বন্ধ করলে মোট জমি ভুলে যায়', () {
    final id = container
        .read(calculatorControllerProvider(scope))
        .parts
        .first
        .id;
    final measurement = shape(LandShape.rectangle, ['68', '']);
    controller().updateMeasurement(id, measurement);
    controller().setFillMode(enabled: true);
    controller().setTargetText('5');

    controller().setFillMode(enabled: false);
    controller().setFillMode(enabled: true);
    measurement.groups[0].inputs.first.primaryController.text = '34';
    controller().updateMeasurement(id, measurement);

    // মোট জমি নেই, তাই ভরা প্রস্থ আর বদলায় না (আগেরটাই থাকে)।
    expect(_feet(measurement, 1), closeTo(32.03, 0.01));
  });
}
