import 'package:digital_amin/core/utils/digit_style.dart';

import '../../plot/presentation/widgets/plot_input_section.dart';
import '../models/land_shape_measurement.dart';
import '../models/measurement_input.dart';
import '../models/measurement_method.dart';
import '../models/measurement_value.dart';
import 'measurement_entry_text.dart';

/// শেয়ারের জন্য এক অংশের দেওয়া মাপগুলো লাইন করে সাজায়।
///
/// ফলাফল: ভাগ অনুযায়ী লাইনের তালিকা। সাধারণ আকৃতিতে একটাই ভাগ; অনিয়মিত জমিতে
/// একাধিক ত্রিভুজ থাকলে প্রতি ত্রিভুজের জন্য একটি ভাগ।
abstract final class ShareInputLines {
  static List<List<String>> forPart(
    LandShapeMeasurement part,
    MeasurementMethod method,
  ) {
    return [
      for (final section in PlotInputSection.fromPart(part))
        [
          for (final row in section.rows)
            ..._rowLine(row.$1, row.$2, method),
        ],
    ];
  }

  static List<String> _rowLine(
    String name,
    List<MeasurementInput> inputs,
    MeasurementMethod method,
  ) {
    final texts = <String>[];
    for (final input in inputs) {
      if (input.isEmpty) continue;
      try {
        texts.add(_describe(input.toValue(), method));
      } on FormatException {
        continue; // ভুল মান বাদ দিয়ে বাকিটা পাঠাই।
      }
    }
    if (texts.isEmpty) return const [];
    return ['${name.localized}: ${texts.join(', ')}'];
  }

  /// ফুট পদ্ধতিতে শুধু ফুট-ইঞ্চি; অন্য পদ্ধতিতে "যা দিয়েছেন → ফুট-ইঞ্চি"।
  static String _describe(MeasurementValue value, MeasurementMethod method) {
    final feet = MeasurementEntryText.asFeetAndInch(value, method);
    if (method == MeasurementMethod.feet) return feet;
    return '${MeasurementEntryText.describe(value, method)} → $feet';
  }
}
