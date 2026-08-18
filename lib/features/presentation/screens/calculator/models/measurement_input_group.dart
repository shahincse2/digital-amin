import 'measurement_input.dart';

class MeasurementInputGroup {
  MeasurementInputGroup({required this.title, List<MeasurementInput>? inputs})
    : inputs = inputs ?? [MeasurementInput()];

  final String title;

  final List<MeasurementInput> inputs;

  void dispose() {
    for (final input in inputs) {
      input.dispose();
    }
  }
}
