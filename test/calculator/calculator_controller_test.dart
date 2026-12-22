import 'package:digital_amin/core/storage/preferences_provider.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/calculator/providers/calculator_controller.dart';
import 'package:digital_amin/features/presentation/screens/calculator/state/calculation_outcome.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/measurement_builders.dart';

void main() {
  late ProviderContainer container;
  late CalculatorScopeId scope;

  CalculatorController controller() =>
      container.read(calculatorControllerProvider(scope).notifier);
  List<int> partIds() => [
    for (final part
        in container.read(calculatorControllerProvider(scope)).parts)
      part.id,
  ];

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
    );
    scope = CalculatorScopeId();
    // autoDispose provider-কে টেস্টের সময় বাঁচিয়ে রাখে।
    container.listen(calculatorControllerProvider(scope), (_, _) {});
  });

  tearDown(() => container.dispose());

  test('শুরুতে ফুট মাধ্যম ও একটি আয়তক্ষেত্র অংশ', () {
    final state = container.read(calculatorControllerProvider(scope));
    expect(state.method, MeasurementMethod.feet);
    expect(state.parts.single.shape, LandShape.rectangle);
  });

  test('মাধ্যম ও আকৃতি বদলানো যায়', () {
    controller().selectMethod(MeasurementMethod.nol);
    controller().selectShape(partIds().first, LandShape.circle);
    final state = container.read(calculatorControllerProvider(scope));
    expect(state.method, MeasurementMethod.nol);
    expect(state.parts.first.shape, LandShape.circle);
  });

  test('অংশ যোগ করলে নতুন আলাদা আইডি পায়; শেষ অংশ মোছা যায় না', () {
    controller().addPart(LandShape.square);
    expect(partIds().toSet().length, 2);

    controller().removePart(partIds().first);
    expect(partIds().length, 1);

    controller().removePart(partIds().first);
    expect(partIds().length, 1);
  });

  test('রিসেটে প্রথম অংশ ও তার আকৃতি থাকে, বাকি অংশ যায়', () {
    final firstId = partIds().first;
    controller().selectShape(firstId, LandShape.circle);
    controller().addPart(LandShape.square);
    final before = container
        .read(calculatorControllerProvider(scope))
        .resetCount;
    controller().reset();
    final state = container.read(calculatorControllerProvider(scope));
    expect(partIds(), [firstId]);
    expect(state.parts.first.shape, LandShape.circle);
    expect(state.resetCount, before + 1);
  });

  test('মাপ না দিলে বার্তাসহ Failure', () {
    final outcome = controller().calculate();
    expect(outcome, isA<CalculationFailure>());
    expect((outcome as CalculationFailure).message, contains('অংশ ১'));
  });

  test('১০০ × ৫০ ফুট → ৫০০০ বর্গফুট ও ইতিহাসের রেকর্ড', () {
    controller().updateMeasurement(
      partIds().first,
      shape(LandShape.rectangle, ['100', '50']),
    );

    final outcome = controller().calculate();
    expect(outcome, isA<CalculationSuccess>());
    final success = outcome as CalculationSuccess;
    expect(success.result.squareFeet, 5000);
    expect(success.sectionAreas, [5000]);
    expect(success.history.id, isNotEmpty);
    expect(success.history.shotok, closeTo(5000 / 435.6, 1e-9));
  });

  test('ভুল মাপে (ঋণাত্মক) Failure, ক্র্যাশ নয়', () {
    controller().updateMeasurement(
      partIds().first,
      shape(LandShape.square, ['-5']),
    );
    expect(controller().calculate(), isA<CalculationFailure>());
  });

  test('দুটি স্ক্রিনের অবস্থা আলাদা থাকে', () {
    final other = CalculatorScopeId();
    container.listen(calculatorControllerProvider(other), (_, _) {});

    controller().selectMethod(MeasurementMethod.nol);

    expect(
      container.read(calculatorControllerProvider(other)).method,
      MeasurementMethod.feet,
    );
  });
}
