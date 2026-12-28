import 'dart:convert';

import 'package:digital_amin/features/presentation/screens/plot/report/plot_pdf_builder.dart';
import 'package:digital_amin/features/presentation/screens/plot/report/plot_report.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final horizontal in [true, false]) {
    testWidgets(
      'ছবিসহ রিপোর্ট থেকে বৈধ PDF তৈরি হয় (${horizontal ? 'পাশাপাশি' : 'উপর-নিচ'})',
      (tester) async {
        final report = PlotReport(
          title: 'জমির বাটোয়ারা',
          generatedOn: 'তারিখ: ২৮/১২/২০২৬',
          owner: const ReportRow('মোট জমি', '৫ শতক'),
          highlights: const [ReportHighlight('ভাগ', '৩')],
          sections: const [
            ReportSection('প্রত্যেকের ভাগ', [ReportRow('অংশ ১', '২ শতক')]),
          ],
          disclaimer: 'আনুমানিক হিসাব।',
          appIntro: 'ডিজিটাল আমিন',
          drawing: ReportDrawing(
            isHorizontal: horizontal,
            header: 'প্রস্থ ১৫ ফুট',
            marks: const ['০', '২০', '৩৫', '৪৫'],
            note: 'লাইনের পাশের সংখ্যা: পিলারের দূরত্ব',
            cells: const [
              ReportDrawingCell(
                title: 'অংশ ১',
                weight: 0.4,
                lines: ['৮৭১ বর্গফুট', '২ শতক'],
                cutLabel: '২০ ফুট',
              ),
              ReportDrawingCell(
                title: 'অংশ ২',
                weight: 0.35,
                lines: ['৪৩৫ বর্গফুট', '১ শতক'],
                cutLabel: '১৫ ফুট',
              ),
              ReportDrawingCell(
                title: 'বাকি',
                weight: 0.25,
                lines: ['২০০ বর্গফুট', '০.৫ শতক'],
                cutLabel: '১০ ফুট',
                isRemaining: true,
              ),
            ],
          ),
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
