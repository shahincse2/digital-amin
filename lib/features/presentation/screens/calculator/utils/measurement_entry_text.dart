import 'package:digital_amin/core/constants/land_constants.dart';
import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/core/utils/digit_style.dart';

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
    final l10n = appL10n;
    final parts = switch (method) {
      MeasurementMethod.feet => [
        (value.primary, l10n.measureFeet),
        (value.secondary, l10n.measureInch),
      ],
      MeasurementMethod.guniya => [
        (value.primary, l10n.measureLink),
        (value.inch, l10n.measureInch),
      ],
      MeasurementMethod.nol => [
        (value.primary, l10n.measureNol),
        (value.secondary, l10n.measureHat),
        (value.inch, l10n.measureInch),
      ],
    };

    final text = parts
        .where((part) => part.$1 != 0)
        .map(
          (part) => '${MeasurementFormatter.formatNumber(part.$1)} ${part.$2}',
        )
        .join(' ');

    return text.isEmpty ? '${'0'.localized} ${l10n.measureFeet}' : text;
  }

  /// মাপটি ফুট-ইঞ্চিতে (যেমন `68 ফুট 0 ইঞ্চি`)।
  static String asFeetAndInch(
    MeasurementValue value,
    MeasurementMethod method,
  ) {
    return MeasurementFormatter.feetAndInch(value.toFeet(method));
  }

  /// এই এককে ১ টি মাপ ফুটে কত (UI-তে নোট দেখানোর জন্য)।
  static String? unitNote(MeasurementMethod method) {
    return switch (method) {
      MeasurementMethod.feet => null,
      MeasurementMethod.guniya => appL10n.unitNoteGuniya(
        '${LandConstants.feetPerGuniya.toInt()}'.localized,
      ),
      MeasurementMethod.nol => appL10n.unitNoteNol(
        '${LandConstants.feetPerNol.toInt()}'.localized,
      ),
    };
  }
}
