import 'package:digital_amin/core/constants/land_constants.dart';

import '../models/measurement_method.dart';
import '../models/measurement_value.dart';
import 'measurement_formatter.dart';

/// ইউজার যে এককে মাপ দিয়েছে, সেটাকে পড়ার মতো লেখায় বদলায়।
///
/// উদাহরণ: গুনিয়া (লিংক) পদ্ধতিতে `6.8 লিংক` বা `2 লিংক 5 ইঞ্চি`।
class MeasurementEntryText {
  const MeasurementEntryText._();

  /// [value]-এর শূন্য নয় এমন অংশগুলো একক সহ জোড়া দেয়।
  static String describe(MeasurementValue value, MeasurementMethod method) {
    final parts = switch (method) {
      MeasurementMethod.feet => [
          (value.primary, 'ফুট'),
          (value.secondary, 'ইঞ্চি'),
        ],
      MeasurementMethod.guniya => [
          (value.primary, 'লিংক'),
          (value.inch, 'ইঞ্চি'),
        ],
      MeasurementMethod.nol => [
          (value.primary, 'নল'),
          (value.secondary, 'হাত'),
          (value.inch, 'ইঞ্চি'),
        ],
    };

    final text = parts
        .where((part) => part.$1 != 0)
        .map((part) => '${MeasurementFormatter.formatNumber(part.$1)} ${part.$2}')
        .join(' ');

    return text.isEmpty ? '0 ফুট' : text;
  }

  /// মাপটি ফুট-ইঞ্চিতে (যেমন `68 ফুট 0 ইঞ্চি`)।
  static String asFeetAndInch(MeasurementValue value, MeasurementMethod method) {
    return MeasurementFormatter.feetAndInch(value.toFeet(method));
  }

  /// এই এককে ১ টি মাপ ফুটে কত (UI-তে নোট দেখানোর জন্য)।
  static String? unitNote(MeasurementMethod method) {
    return switch (method) {
      MeasurementMethod.feet => null,
      MeasurementMethod.guniya => '১ লিংক = ${LandConstants.feetPerGuniya.toInt()} ফুট',
      MeasurementMethod.nol => '১ নল = ${LandConstants.feetPerNol.toInt()} ফুট (৪ হাত)',
    };
  }
}
