import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/features/presentation/screens/amin_profile/models/amin_profile.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/calculation_result.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/plot/data/plot_json.dart';
import 'package:digital_amin/features/presentation/screens/plot/domain/entities/plot.dart';
import 'package:digital_amin/features/presentation/screens/plot/models/plot_boundaries.dart';
import 'package:digital_amin/features/presentation/screens/plot/models/plot_draft.dart';
import 'package:digital_amin/features/presentation/screens/plot/report/plot_report_builder.dart';
import 'package:flutter_test/flutter_test.dart';

Plot _plot({PlotBoundaries boundaries = const PlotBoundaries()}) => Plot(
  id: 'p',
  division: 'খুলনা',
  district: 'মেহেরপুর',
  upazila: 'গাংনী',
  union: 'কাথুলী',
  mouza: 'আমঝুপি',
  jlNumber: '56',
  dagNumber: '85/2',
  boundaries: boundaries,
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

const _filled = PlotBoundaries(
  north: 'সরকারি রাস্তা',
  south: 'করিম মিয়ার জমি',
  east: 'পুকুর',
  west: ' ',
);

void main() {
  group('PlotBoundaries', () {
    test('ফাঁকা কি না ঠিকভাবে বোঝে', () {
      expect(const PlotBoundaries().isEmpty, isTrue);
      expect(const PlotBoundaries(north: '  ').isEmpty, isTrue);
      expect(_filled.isEmpty, isFalse);
    });

    test('trimmed ফাঁকা জায়গা কাটে', () {
      expect(const PlotBoundaries(east: ' পুকুর ').trimmed().east, 'পুকুর');
    });

    test('JSON থেকে ফিরলে একই থাকে; null হলে ফাঁকা', () {
      expect(PlotBoundaries.fromJson(_filled.toJson()), _filled.trimmed());
      expect(PlotBoundaries.fromJson(null).isEmpty, isTrue);
    });
  });

  group('প্লট সেভ ও ব্যাকআপ', () {
    test('চৌহদ্দি JSON-এ গিয়ে ফেরত আসে', () {
      final back = plotFromJson(plotToJson(_plot(boundaries: _filled)));
      expect(back.boundaries.north, 'সরকারি রাস্তা');
      expect(back.boundaries.south, 'করিম মিয়ার জমি');
      expect(back.boundaries.east, 'পুকুর');
    });

    test('চৌহদ্দি না থাকলে JSON-এ কী বসে না', () {
      expect(plotToJson(_plot()).containsKey('boundaries'), isFalse);
    });

    test('পুরোনো সেভ (boundaries কী ছাড়া) পড়া যায়', () {
      final json = plotToJson(_plot())..remove('boundaries');
      expect(plotFromJson(json).boundaries.isEmpty, isTrue);
    });

    test('প্লট থেকে খসড়ায় চৌহদ্দি যায়', () {
      final draft = PlotDraft.fromPlot(_plot(boundaries: _filled));
      expect(draft.boundaries.east, 'পুকুর');
      expect(draft.copyWith(ownerName: 'রহিম').boundaries.east, 'পুকুর');
    });
  });

  group('রিপোর্ট', () {
    final now = DateTime(2026, 12, 27);

    test('চৌহদ্দি থাকলে আলাদা ভাগ আসে, না দেওয়া দিক "দেওয়া হয়নি"', () {
      final report = PlotReportBuilder.build(
        _plot(boundaries: _filled),
        const AminProfile(),
        now,
      );
      final section = report.sections.firstWhere(
        (s) => s.title == appL10n.plotSectionBoundaries,
      );

      expect(section.rows, hasLength(4));
      expect(section.rows.first.value, 'সরকারি রাস্তা');
      expect(section.rows.last.value, appL10n.plotNotGiven);
      expect(report.toText(), contains('করিম মিয়ার জমি'));
    });

    test('চৌহদ্দি না থাকলে ভাগটিই আসে না', () {
      final report = PlotReportBuilder.build(_plot(), const AminProfile(), now);
      final titles = [for (final s in report.sections) s.title];
      expect(titles, isNot(contains(appL10n.plotSectionBoundaries)));
    });
  });
}
