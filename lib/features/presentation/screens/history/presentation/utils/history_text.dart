import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/l10n/app_localizations.dart';

import '../../../calculator/models/measurement_method.dart';
import '../../domain/entities/measurement_history.dart';

/// ইতিহাসের কার্ড ও বিস্তারিত পাতার লেখা (শিরোনাম, সময়, তারিখ)।
abstract final class HistoryText {
  /// যেমন "সকাল ৯:৩০ — ফুট পদ্ধতি"।
  static String title(AppLocalizations l10n, MeasurementHistory item) {
    final text = time(l10n, item.createdAt);
    return switch (item.method) {
      MeasurementMethod.feet => l10n.historyTitleFeet(text),
      MeasurementMethod.guniya => l10n.historyTitleGuniya(text),
      MeasurementMethod.nol => l10n.historyTitleNol(text),
    };
  }

  /// যেমন "সকাল ৯:৩০"।
  static String time(AppLocalizations l10n, DateTime dateTime) {
    final hour = dateTime.hour;
    final minute = dateTime.minute;

    final period = switch (hour) {
      >= 4 && < 12 => l10n.timeMorning,
      >= 12 && < 15 => l10n.timeNoon,
      >= 15 && < 18 => l10n.timeAfternoon,
      >= 18 && < 20 => l10n.timeEvening,
      _ => l10n.timeNight,
    };

    final displayHour = hour % 12 == 0 ? 12 : hour % 12;
    final clock = '$displayHour:${minute.toString().padLeft(2, '0')}'.localized;
    return l10n.timeOfDay(period, clock);
  }

  /// যেমন "১৯ ডিসেম্বর"।
  static String date(AppLocalizations l10n, DateTime date) {
    final month = switch (date.month) {
      1 => l10n.month1,
      2 => l10n.month2,
      3 => l10n.month3,
      4 => l10n.month4,
      5 => l10n.month5,
      6 => l10n.month6,
      7 => l10n.month7,
      8 => l10n.month8,
      9 => l10n.month9,
      10 => l10n.month10,
      11 => l10n.month11,
      _ => l10n.month12,
    };
    return l10n.dateMonthDay(month, date.day.toString().localized);
  }
}
