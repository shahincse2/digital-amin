import 'package:digital_amin/core/clock/clock_provider.dart';
import 'package:digital_amin/core/storage/preferences_provider.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/providers/calculator_controller.dart';
import 'package:digital_amin/features/presentation/screens/calculator/state/calculation_outcome.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/measurement_builders.dart';

void main() {
  test('ইতিহাসের সময় ঘড়ি থেকে আসে (ঠিক করা সময় দিলে সেটাই পায়)', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final fixed = DateTime(2026, 5, 17, 9, 30);
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(preferences),
        clockProvider.overrideWithValue(() => fixed),
      ],
    );
    addTearDown(container.dispose);

    final scope = CalculatorScopeId();
    final provider = calculatorControllerProvider(scope);
    container.listen(provider, (_, _) {});
    final controller = container.read(provider.notifier);
    controller.updateMeasurement(
      container.read(provider).parts.first.id,
      shape(LandShape.rectangle, ['100', '50']),
    );

    final outcome = controller.calculate() as CalculationSuccess;

    expect(outcome.history.createdAt, fixed);
    expect(outcome.history.id, fixed.microsecondsSinceEpoch.toString());
  });
}
