import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/core/utils/decimal_text.dart';
import 'package:digital_amin/core/utils/digit_style.dart';

import '../../amin_profile/models/amin_profile.dart';
import '../../plot/report/plot_report.dart';
import '../../plot/report/report_letterhead.dart';
import '../models/calculation_result.dart';
import '../models/measurement_method.dart';
import 'measurement_formatter.dart';
import 'result_share_text.dart';

/// ক্যালকুলেটরের ফল বা সেভ করা হিসাব থেকে PDF/লেখার রিপোর্ট বানায়।
abstract final class CalculationReportBuilder {
  /// [infoRows] (যেমন তারিখ, দাগ) থাকলে সবার আগে "হিসাবের তথ্য" অংশে বসে।
  static PlotReport build({
    required AminProfile profile,
    required DateTime now,
    required MeasurementMethod method,
    required List<SharePart> parts,
    required CalculationResult result,
    List<ReportRow> infoRows = const [],
  }) {
    final l10n = appL10n;
    String number(double value) => MeasurementFormatter.formatNumber(value);
    final date = '${now.day}/${now.month}/${now.year}'.localized;

    return PlotReport(
      title: l10n.reportCalcTitle,
      generatedOn: l10n.reportDate(date),
      letterhead: ReportLetterheadBuilder.from(profile),
      owner: ReportRow(l10n.reportMethodLabel, method.label),
      highlights: [
        ReportHighlight(l10n.unitSquareFeet, number(result.squareFeet)),
        ReportHighlight(
          l10n.reportAmount,
          number(result.shotok),
          unit: l10n.summaryShotok,
        ),
        ReportHighlight(l10n.summaryKatha, number(result.katha)),
      ],
      sections: [
        if (infoRows.isNotEmpty) ReportSection(l10n.reportCalcInfo, infoRows),
        for (var i = 0; i < parts.length; i++) _part(i, parts[i]),
        ReportSection(l10n.resultTitle, [
          ReportRow(l10n.unitSquareFeet, number(result.squareFeet)),
          ReportRow(l10n.summaryBigha, number(result.bigha)),
          ReportRow(l10n.summaryKatha, number(result.katha)),
          ReportRow(l10n.summaryShotok, number(result.shotok)),
        ]),
      ],
      disclaimer: l10n.shareDisclaimer,
      appIntro: l10n.reportAppIntro,
    );
  }

  /// PDF ফাইলের নাম, যেমন `measurement_2026-12-28.pdf` (শুধু ইংরেজি অক্ষর ও অঙ্ক)।
  static String fileName(DateTime date) {
    String two(int value) => value.toString().padLeft(2, '0');
    return 'measurement_${date.year}-${two(date.month)}-${two(date.day)}.pdf';
  }

  static ReportSection _part(int index, SharePart part) {
    final l10n = appL10n;
    final triangles = part.triangleAreas;
    final splitByTriangle =
        triangles.length > 1 && part.inputs.length == triangles.length;

    final rows = <ReportRow>[
      ReportRow(
        l10n.reportArea,
        l10n.squareFeetAmount(DecimalText.trimmed(part.squareFeet).localized),
      ),
    ];

    if (splitByTriangle) {
      for (var t = 0; t < triangles.length; t++) {
        rows
          ..add(ReportRow.heading(_triangle(t, triangles[t])))
          ..addAll(_inputRows(part.inputs[t]));
      }
    } else {
      for (var t = 0; t < triangles.length; t++) {
        rows.add(ReportRow.heading(_triangle(t, triangles[t])));
      }
      for (final lines in part.inputs) {
        rows.addAll(_inputRows(lines));
      }
    }

    return ReportSection(
      l10n.resultPart('${index + 1}'.localized, part.shape.label),
      rows,
    );
  }

  static String _triangle(int index, double area) => appL10n.resultTriangle(
    '${index + 1}'.localized,
    DecimalText.trimmed(area).localized,
  );

  /// "দৈর্ঘ্য: ১০ ফুট" লাইনকে প্রথম ": "-এ ভেঙে নাম ও মান করে।
  static List<ReportRow> _inputRows(List<String> lines) {
    return [
      for (final line in lines)
        if (line.contains(': '))
          ReportRow(
            line.substring(0, line.indexOf(': ')),
            line.substring(line.indexOf(': ') + 2),
          )
        else
          ReportRow.heading(line),
    ];
  }
}
