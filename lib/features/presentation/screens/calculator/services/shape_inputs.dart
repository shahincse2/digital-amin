import 'package:digital_amin/core/l10n/app_l10n.dart';

import '../models/group_title.dart';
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
  ///
  /// [titleKey] হলো [GroupTitle]-এর কী; বার্তায় এর নাম বসে।
  MeasurementInputGroup group(int index, String titleKey) {
    if (index >= groupCount) {
      throw FormatException(
        appL10n.errMissingField(GroupTitle.display(titleKey)),
      );
    }
    return measurement.groups[index];
  }

  /// [index] নম্বর group-এর সব ঘরের যোগফল (ফুট)।
  double sum(int index, String titleKey) =>
      sumOf(group(index, titleKey).inputs, method);

  /// [sum], তবে শূন্য বা ঋণাত্মক হলে [FormatException]।
  double positive(int index, String titleKey) =>
      requirePositive(sum(index, titleKey), GroupTitle.display(titleKey));

  /// ঘরগুলোর যোগফল (ফুট); একটিও ঘর না থাকলে [FormatException]।
  static double sumOf(List<MeasurementInput> inputs, MeasurementMethod method) {
    if (inputs.isEmpty) {
      throw FormatException(appL10n.errEmptyInput);
    }
    return inputs.fold<double>(0, (sum, input) => sum + input.toFeet(method));
  }

  /// [value] ধনাত্মক না হলে "[field]-এর মাপ দিন।" বলে ব্যর্থ হয়।
  static double requirePositive(double value, String field) {
    if (value <= 0) {
      throw FormatException(appL10n.errEnterField(field));
    }
    return value;
  }
}
