import 'group_title.dart';
import 'measurement_input.dart';

class MeasurementInputGroup {
  MeasurementInputGroup({required this.title, List<MeasurementInput>? inputs})
    : inputs = inputs ?? [MeasurementInput()];

  /// ভাষা-নিরপেক্ষ নামের কী (দেখুন [GroupTitle]); সেভ হয় এটাই।
  final String title;

  /// বেছে নেওয়া ভাষায় দেখানোর নাম।
  String get displayTitle => GroupTitle.display(title);

  final List<MeasurementInput> inputs;

  void dispose() {
    for (final input in inputs) {
      input.dispose();
    }
  }
}
