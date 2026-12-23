import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/core/utils/decimal_text.dart';
import 'package:digital_amin/core/utils/digit_style.dart';

import '../../domain/entities/plot.dart';
import 'mouza_label.dart';

/// প্লটের বিস্তারিত পাতার লেখা তৈরির ছোট ফাংশন (UI ছাড়া, সহজে টেস্ট করা যায়)।
///
/// ফলাফল ASCII অঙ্কে; দেখানোর সময় `.localized` দিয়ে বাংলা অঙ্ক হয়।
abstract final class PlotDetailText {
  /// "মৌজা • ইউনিয়ন • উপজেলা • জেলা"; কিছু না থাকলে বার্তা।
  static String location(Plot plot) {
    final parts = <String>[
      if (plot.mouza.trim().isNotEmpty) mouzaLabel(plot.mouza),
      if (plot.union.trim().isNotEmpty) plot.union,
      if (plot.upazila.trim().isNotEmpty) plot.upazila,
      if (plot.district.trim().isNotEmpty) plot.district,
    ];
    return parts.isEmpty ? appL10n.plotNoAddress : parts.join(' • ');
  }

  /// শিরোনাম "দাগ নং ৮৫"; দাগ না থাকলে "দাগ নম্বর নেই"। ফলাফল `.localized` করা।
  static String dagTitle(Plot plot) {
    final dag = plot.dagNumber.trim();
    if (dag.isEmpty) return appL10n.plotDagMissing;
    return appL10n.plotDag(dag.localized);
  }

  /// ঐচ্ছিক ঘর ফাঁকা হলে "দেওয়া হয়নি"।
  static String optional(String? value) {
    if (value == null || value.trim().isEmpty) return appL10n.plotNotGiven;
    return value;
  }

  /// সর্বোচ্চ ২ দশমিক, অপ্রয়োজনীয় শূন্য বাদ (`12`, `12.5`, `3.46`)।
  static String number(double value) => DecimalText.trimmed(value);
}
