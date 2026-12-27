import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/core/utils/decimal_text.dart';
import 'package:digital_amin/core/utils/digit_style.dart';

import '../../converter/models/land_unit.dart';
import '../../land_price/utils/taka_text.dart';
import '../models/work_step.dart';

/// খাতার লেখা সাজানোর ছোট সহায়ক: অঙ্ক বেছে নেওয়া ভাষায়, ৩ দশমিক পর্যন্ত।
abstract final class WorkFormat {
  /// `14,400` বা `3.025` (কমাসহ, ইউজারের অঙ্কে)।
  static String number(double value) => DecimalText.grouped(value).localized;

  /// লক্ষ-কোটি কমাসহ টাকার অঙ্ক।
  static String taka(double value) => TakaText.format(value).localized;

  /// `বর্গফুট` (সংক্ষিপ্ত নাম)।
  static String get sqft => LandUnit.squareFeet.shortLabel;

  /// "[সংখ্যা] [একক]" লাইন।
  static String withUnit(double value, String unit) => '${number(value)} $unit';

  /// ধাপের শিরোনাম "ধাপ ১: …"।
  static String stepTitle(int index, String title) =>
      appL10n.guideStepTitle('${index + 1}'.localized, title);

  /// ধাপগুলোকে ১, ২, ৩… নম্বর দিয়ে সাজায় (শেষ "উত্তর" ধাপে নম্বর নেই)।
  static List<WorkStep> numbered(
    List<WorkStep> steps, {
    bool lastIsAnswer = true,
  }) {
    final count = lastIsAnswer ? steps.length - 1 : steps.length;
    return [
      for (var i = 0; i < steps.length; i++)
        if (i < count)
          WorkStep(title: stepTitle(i, steps[i].title), lines: steps[i].lines)
        else
          steps[i],
    ];
  }
}
