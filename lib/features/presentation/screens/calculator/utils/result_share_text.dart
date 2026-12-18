import 'package:digital_amin/core/utils/decimal_text.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/l10n/app_localizations.dart';

import '../models/calculation_result.dart';
import '../models/land_shape.dart';
import '../models/measurement_method.dart';
import 'measurement_formatter.dart';

/// শেয়ারের লেখায় এক অংশের তথ্য।
class SharePart {
  const SharePart(
    this.shape,
    this.squareFeet, {
    this.triangleAreas = const [],
    this.inputs = const [],
  });

  final LandShape shape;
  final double squareFeet;
  final List<double> triangleAreas;

  /// দেওয়া মাপের লাইন, ভাগ অনুযায়ী (দেখুন `ShareInputLines`)। ত্রিভুজ-ভাগ থাকলে
  /// ভাগের সংখ্যা [triangleAreas]-এর সমান হয়।
  final List<List<String>> inputs;

  bool get hasDetails =>
      triangleAreas.isNotEmpty || inputs.any((lines) => lines.isNotEmpty);
}

/// ফলাফল শেয়ার করার সাধারণ লেখা বানায়। লেখা বেছে নেওয়া ভাষায় হয়।
abstract final class ResultShareText {
  /// [parts]-এর প্রতিটি অংশের আকৃতি, ক্ষেত্রফল (বর্গফুটে) এবং অনিয়মিত জমির
  /// ত্রিভুজ-ভিত্তিক ভাগ (না থাকলে ফাঁকা)। ফলাফলের শিটে যা দেখা যায়, শেয়ারেও তাই যায়।
  static String build(
    AppLocalizations l10n, {
    required MeasurementMethod method,
    required List<SharePart> parts,
    required CalculationResult result,
  }) {
    String number(double value) => MeasurementFormatter.formatNumber(value);
    final showParts = parts.length > 1 || parts.any((part) => part.hasDetails);

    final lines = <String>[
      '${l10n.appName} — ${l10n.resultTitle}',
      l10n.resultMethod(method.label),
      '',
      if (showParts) ...[
        for (var i = 0; i < parts.length; i++) ...[
          '${l10n.resultPart('${i + 1}'.localized, parts[i].shape.label)}: '
              '${l10n.squareFeetAmount(DecimalText.fixed(parts[i].squareFeet).localized)}',
          ..._details(l10n, parts[i]),
        ],
        '',
      ],
      '${l10n.summaryTotalSquareFeet}: '
          '${l10n.squareFeetAmount(number(result.squareFeet))}',
      '${l10n.summaryBigha}: ${l10n.bighaAmount(number(result.bigha))}',
      '${l10n.summaryKatha}: ${l10n.kathaAmount(number(result.katha))}',
      '${l10n.summaryShotok}: ${l10n.shotokAmount(number(result.shotok))}',
      '',
      l10n.shareDisclaimer,
    ];
    return lines.join('\n');
  }

  /// এক অংশের ত্রিভুজ-ভাগ ও দেওয়া মাপের লাইন (ভেতরে সরিয়ে)।
  static List<String> _details(AppLocalizations l10n, SharePart part) {
    final triangles = part.triangleAreas;
    final splitByTriangle =
        triangles.length > 1 && part.inputs.length == triangles.length;

    if (splitByTriangle) {
      return [
        for (var t = 0; t < triangles.length; t++) ...[
          '  ${l10n.resultTriangle(
            '${t + 1}'.localized,
            triangles[t].toStringAsFixed(2).localized,
          )}',
          for (final line in part.inputs[t]) '    $line',
        ],
      ];
    }

    return [
      for (var t = 0; t < triangles.length; t++)
        '  ${l10n.resultTriangle(
          '${t + 1}'.localized,
          triangles[t].toStringAsFixed(2).localized,
        )}',
      for (final lines in part.inputs)
        for (final line in lines) '  $line',
    ];
  }
}
