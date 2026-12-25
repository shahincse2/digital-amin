import 'dart:convert';

import 'package:digital_amin/features/presentation/screens/plot/report/plot_pdf_builder.dart';
import 'package:digital_amin/features/presentation/screens/plot/report/plot_report.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('বাংলা লেখাসহ রিপোর্ট থেকে বৈধ PDF তৈরি হয়', (tester) async {
    const report = PlotReport(
      title: 'জমির তথ্য প্রতিবেদন',
      generatedOn: 'তারিখ: ২৪/১২/২০২৬',
      letterhead: ReportLetterhead(
        name: 'শাহিন আলম',
        leftLines: ['পিতার নাম: মন্টু মিয়া', 'ঠিকানা: রামনগর'],
        rightLines: ['লাইসেন্স নম্বর: ১২৩৪/৪৫', 'মোবাইল নম্বর: ০১৭১২৩৪৫৬৭৮'],
      ),
      highlights: [
        ReportHighlight('দাগ নাম্বার', '১৫/৪৫'),
        ReportHighlight('খতিয়ান নাম্বার', '৪৫'),
        ReportHighlight('জমির পরিমাণ', '৫.৭৯', unit: 'শতক'),
      ],
      sections: [
        ReportSection('প্রশাসনিক অবস্থান', [ReportRow('বিভাগ', 'খুলনা')]),
        ReportSection('প্লট পরিচিতি', [ReportRow('মালিকের নাম', 'রউফ')]),
        ReportSection('পরিমাপের তথ্য', [
          ReportRow.heading('আয়তক্ষেত্র'),
          ReportRow('দৈর্ঘ্য', '৪৫ ফুট ০ ইঞ্চি'),
        ]),
        ReportSection('হিসাবের ফলাফল', [ReportRow('বর্গফুট', '২৫২০')]),
      ],
      disclaimer: 'আনুমানিক হিসাব।',
    );

    final bytes = (await tester.runAsync(() => PlotPdfBuilder.build(report)))!;

    expect(latin1.decode(bytes.sublist(0, 5)), '%PDF-');
    expect(bytes.length, greaterThan(1000));
  });
}
