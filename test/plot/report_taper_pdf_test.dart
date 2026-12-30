import 'dart:convert';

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
}
