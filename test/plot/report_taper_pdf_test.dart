import 'dart:convert';

import 'package:digital_amin/features/presentation/screens/partition/services/quad_geometry.dart';
import 'package:digital_amin/features/presentation/screens/plot/report/plot_pdf_builder.dart';
import 'package:digital_amin/features/presentation/screens/plot/report/plot_report.dart';
import 'package:flutter_test/flutter_test.dart';

PlotReport _report({required double top, required bool withTopMarks}) =>
    PlotReport(
      title: 'জমির বাটোয়ারা',
      generatedOn: 'তারিখ: ২৯/১২/২০২৬',
      owner: const ReportRow('মোট জমি', '৫ শতক'),
      highlights: const [ReportHighlight('ভাগ', '২')],
      sections: const [
        ReportSection('প্রত্যেকের ভাগ', [
          ReportRow('অংশ ১', '২ শতক\n১ম বাহু ১৭ ফুট: পিলার ০–১৭'),
        ]),
      ],
      disclaimer: 'আনুমানিক হিসাব।',
      appIntro: 'ডিজিটাল আমিন',
      drawing: ReportDrawing(
        isHorizontal: true,
        taper: ReportTaper(
          topLength: top,
          bottomLength: 30,
          topMarks: withTopMarks ? const ['০', '১৭', '২৫', '৩৪'] : const [],
          bottomMarks: const ['০', '১৫', '২২.৫', '৩০'],
          topLabel: top == 0 ? null : '১ম বাহু: ৩৪ ফুট',
          bottomLabel: '২য় বাহু: ৩০ ফুট',
        ),
        cells: const [
          ReportDrawingCell(
            title: 'অংশ ১',
            weight: 1088,
            lines: ['১,০৮৮ বর্গফুট', '২.৪৯৮ শতক'],
          ),
          ReportDrawingCell(
            title: 'অংশ ২',
            weight: 544,
            lines: ['৫৪৪ বর্গফুট', '১.২৪৯ শতক'],
          ),
          ReportDrawingCell(
            title: 'বাকি',
            weight: 20,
            isRemaining: true,
            lines: ['২০ বর্গফুট', '০.০৪৬ শতক'],
          ),
        ],
      ),
    );

void main() {
  for (final trapezoid in [true, false]) {
    testWidgets(
      'ছবিসহ রিপোর্ট থেকে বৈধ PDF তৈরি হয় (${trapezoid ? 'ট্রাপিজিয়াম' : 'ত্রিভুজ'})',
      (tester) async {
        final report = _report(
          top: trapezoid ? 34 : 0,
          withTopMarks: trapezoid,
        );

        final bytes = (await tester.runAsync(
          () => PlotPdfBuilder.build(report),
        ))!;

        expect(latin1.decode(bytes.sublist(0, 5)), '%PDF-');
        expect(bytes.length, greaterThan(1000));
      },
    );
  }
  testWidgets('ছবিসহ রিপোর্ট থেকে বৈধ PDF তৈরি হয় (চতুর্ভুজ)', (tester) async {
    final base = _report(top: 34, withTopMarks: true);
    final report = PlotReport(
      title: base.title,
      generatedOn: base.generatedOn,
      owner: base.owner,
      highlights: base.highlights,
      sections: base.sections,
      disclaimer: base.disclaimer,
      appIntro: base.appIntro,
      drawing: ReportDrawing(
        isHorizontal: true,
        cells: base.drawing!.cells,
        quad: ReportQuad(
          geometry: QuadGeometry.of(
            ab: 68,
            bc: 58.7,
            cd: 68,
            da: 70,
            diagonal: 93.11,
          ),
          boundaries: const [0, 0.2, 0.6, 1],
          sideLabels: const [
            'ক–খ বাহু: ৬৮ ফুট',
            'খ–গ বাহু: ৫৮.৭ ফুট',
            'গ–ঘ বাহু: ৬৮ ফুট',
            'ঘ–ক বাহু: ৭০ ফুট',
          ],
          corners: const ['ক', 'খ', 'গ', 'ঘ'],
        ),
      ),
    );

    final bytes = (await tester.runAsync(() => PlotPdfBuilder.build(report)))!;

    expect(latin1.decode(bytes.sublist(0, 5)), '%PDF-');
    expect(bytes.length, greaterThan(1000));
  });
}
