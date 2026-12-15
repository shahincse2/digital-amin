import '../models/land_shape_measurement.dart';
import '../models/measurement_input.dart';
import '../models/measurement_input_group.dart';
import '../models/measurement_method.dart';

/// একটি আকৃতির ইনপুট ঘরগুলো থেকে ফুটে মান পড়ার সহায়ক।
///
/// প্রতিটি group-এর সব ঘরের যোগফল ফুটে দেয় (যেমন এক পাশ দুই ধাপে মাপলে)।
class ShapeInputs {
  const ShapeInputs(this.measurement, this.method);

  final LandShapeMeasurement measurement;
  final MeasurementMethod method;

  int get groupCount => measurement.groups.length;

  /// [index] নম্বর group; না থাকলে [FormatException]।
  MeasurementInputGroup group(int index, String title) {
    if (index >= groupCount) {
      throw FormatException('$title-এর মাপ পাওয়া যায়নি।');
    }
    return measurement.groups[index];
  }

  /// [index] নম্বর group-এর সব ঘরের যোগফল (ফুট)।
  double sum(int index, String title) =>
      sumOf(group(index, title).inputs, method);

  /// [sum], তবে শূন্য বা ঋণাত্মক হলে [FormatException]।
  double positive(int index, String title) =>
      requirePositive(sum(index, title), title);

  /// ঘরগুলোর যোগফল (ফুট); একটিও ঘর না থাকলে [FormatException]।
  static double sumOf(List<MeasurementInput> inputs, MeasurementMethod method) {
    if (inputs.isEmpty) {
      throw const FormatException('মাপের ঘর খালি রাখা যাবে না।');
    }
    return inputs.fold<double>(0, (sum, input) => sum + input.toFeet(method));
  }

  /// [value] ধনাত্মক না হলে "[field]-এর মাপ দিন।" বলে ব্যর্থ হয়।
  static double requirePositive(double value, String field) {
    if (value <= 0) {
      throw FormatException('$field-এর মাপ দিন।');
    }
    return value;
  }
}
