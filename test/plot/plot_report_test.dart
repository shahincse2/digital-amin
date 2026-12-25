import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/features/presentation/screens/amin_profile/models/amin_profile.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/calculation_result.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/plot/domain/entities/plot.dart';
import 'package:digital_amin/features/presentation/screens/plot/report/plot_share.dart';
import 'package:digital_amin/features/presentation/screens/plot/report/plot_report_builder.dart';
import 'package:flutter_test/flutter_test.dart';

Plot _plot({String mouza = 'আমঝুপি', String dag = '85/2'}) => Plot(
  id: 'p',
  division: 'খুলনা',
  district: 'মেহেরপুর',
  upazila: 'গাংনী',
  union: 'কাথুলী',
  mouza: mouza,
  jlNumber: '56',
  dagNumber: dag,
  shotok: 5,
  measurementMethod: MeasurementMethod.feet,
  createdAt: DateTime(2026),
  calculationResult: const CalculationResult(
    squareFeet: 2178,
    bigha: 0.15,
    katha: 3,
    shotok: 5,
  ),
);

void main() {
  final now = DateTime(2026, 12, 24);

  test('রিপোর্টে প্লটের সব ভাগ থাকে, আমিন না থাকলে "প্রস্তুতকারক" থাকে না', () {
    final report = PlotReportBuilder.build(_plot(), const AminProfile(), now);
    final titles = [for (final section in report.sections) section.title];

    expect(titles, contains(appL10n.plotSectionAdmin));
    expect(titles, isNot(contains(appL10n.plotSectionIdentity)));
    expect(titles, contains(appL10n.plotSectionMeasurement));
    expect(titles, contains(appL10n.resultTitle));
    expect(report.letterhead, isNull);
  });

  test('উপরে দাগ, খতিয়ান ও পরিমাণ (শতক) আসে', () {
    final report = PlotReportBuilder.build(_plot(), const AminProfile(), now);

    expect(report.highlights, hasLength(3));
    expect(report.highlights.first.label, appL10n.infoDag);
    expect(report.highlights[1].unit, appL10n.summaryShotok);
    expect(report.highlights.last.label, appL10n.infoKhatian);
    expect(report.owner.label, appL10n.infoOwner);
  });

  test('আমিনের তথ্য থাকলে শুধু ভরা ঘরগুলো আসে', () {
    final report = PlotReportBuilder.build(
      _plot(),
      const AminProfile(name: 'রহিম', licenseNumber: 'ল-১২'),
      now,
    );
    final head = report.letterhead!;

    expect(head.name, 'রহিম');
    expect(head.leftLines, isEmpty);
    expect(head.rightLines, hasLength(1));
    expect(head.rightLines.single, contains('ল-১২'));
  });

  test('মৌজা ফাঁকা থাকলে "দেওয়া হয়নি" আসে', () {
    final report = PlotReportBuilder.build(
      _plot(mouza: ' '),
      const AminProfile(),
      now,
    );
    final admin = report.sections.first;
    final mouza = admin.rows.firstWhere(
      (row) => row.label == appL10n.infoMouza,
    );

    expect(mouza.value, appL10n.plotNotGiven);
  });

  test('PDF ফাইলের নামে শুধু ইংরেজি অক্ষর ও অঙ্ক থাকে', () {
    expect(plotPdfFileName(_plot(dag: '৮৫/২')), 'plot_dag_85-2.pdf');
    expect(plotPdfFileName(_plot(dag: ' ')), 'plot.pdf');
  });

  test('লেখা হিসেবে শেয়ারে শিরোনাম, সব ভাগ ও আমিনের তথ্য থাকে', () {
    final report = PlotReportBuilder.build(
      _plot(),
      const AminProfile(name: 'রহিম', licenseNumber: 'ল-১২'),
      now,
    );
    final text = report.toText();

    expect(text, contains(report.title));
    expect(text, contains('— ${appL10n.plotSectionAdmin} —'));
    expect(text, contains('${appL10n.infoDivision}: খুলনা'));
    expect(text, contains('${appL10n.aminLicenseNumber}: ল-১২'));
    expect(text.indexOf('রহিম'), lessThan(text.indexOf(report.title)));
    expect(text, contains(report.disclaimer));
    expect(text, endsWith(report.appIntro));
  });
}
