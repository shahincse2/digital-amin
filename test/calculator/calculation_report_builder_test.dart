import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/features/presentation/screens/amin_profile/models/amin_profile.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/calculation_result.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/calculator/utils/calculation_report_builder.dart';
import 'package:digital_amin/features/presentation/screens/calculator/utils/result_share_text.dart';
import 'package:digital_amin/features/presentation/screens/plot/report/plot_report.dart';
import 'package:flutter_test/flutter_test.dart';

const _result = CalculationResult(
  squareFeet: 2178,
  bigha: 0.15,
  katha: 3,
  shotok: 5,
);

void main() {
  final now = DateTime(2026, 12, 28);

  test('প্রতি অংশের জন্য একটি অংশ-সেকশন, দেওয়া মাপ সারি হয়ে আসে', () {
    final report = CalculationReportBuilder.build(
      profile: const AminProfile(),
      now: now,
      method: MeasurementMethod.feet,
      parts: const [
        SharePart(
          LandShape.rectangle,
          1089,
          inputs: [
            ['দৈর্ঘ্য: ৩৩ ফুট', 'প্রস্থ: ৩৩ ফুট'],
          ],
        ),
        SharePart(LandShape.square, 1089),
      ],
      result: _result,
    );

    final titles = [for (final section in report.sections) section.title];
    expect(titles.last, appL10n.resultTitle);
    expect(report.sections, hasLength(3)); // দুই অংশ + মোট ফল

    final first = report.sections.first.rows;
    expect(first.first.label, appL10n.reportArea);
    expect(first.map((row) => row.label), contains('দৈর্ঘ্য'));
    expect(first.firstWhere((row) => row.label == 'দৈর্ঘ্য').value, '৩৩ ফুট');
    expect(report.owner.value, MeasurementMethod.feet.label);
    expect(report.highlights, hasLength(3));
    expect(report.letterhead, isNull);
  });

  test('তারিখ/দাগের সারি দিলে সবার আগে "হিসাবের তথ্য" আসে', () {
    final report = CalculationReportBuilder.build(
      profile: const AminProfile(),
      now: now,
      method: MeasurementMethod.guniya,
      parts: const [SharePart(LandShape.square, 1089)],
      result: _result,
      infoRows: const [ReportRow('তারিখ', '২৮ ডিসেম্বর')],
    );

    expect(report.sections.first.title, appL10n.reportCalcInfo);
    expect(report.sections.first.rows.single.value, '২৮ ডিসেম্বর');
  });

  test('PDF ফাইলের নামে শুধু ইংরেজি অক্ষর ও অঙ্ক', () {
    expect(
      CalculationReportBuilder.fileName(DateTime(2026, 3, 5)),
      'measurement_2026-03-05.pdf',
    );
  });
}
