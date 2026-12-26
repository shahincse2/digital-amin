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
      owner: ReportRow('মালিকের নাম', 'রউফ'),
      highlights: [
        ReportHighlight('দাগ নাম্বার', '১৫/৪৫'),
        ReportHighlight('জমির পরিমাণ', '৫.৭৯', unit: 'শতক'),
        ReportHighlight('খতিয়ান নাম্বার', '৪৫'),
      ],
      sections: [
        ReportSection('প্রশাসনিক অবস্থান', [ReportRow('বিভাগ', 'খুলনা')]),
        ReportSection('পরিমাপের তথ্য', [
          ReportRow.heading('আয়তক্ষেত্র'),
          ReportRow('দৈর্ঘ্য', '৪৫ ফুট ০ ইঞ্চি'),
        ]),
        ReportSection('হিসাবের ফলাফল', [ReportRow('বর্গফুট', '২৫২০')]),
      ],
      disclaimer: 'আনুমানিক হিসাব।',
      appIntro: 'ডিজিটাল আমিন',
    );

    final bytes = (await tester.runAsync(() => PlotPdfBuilder.build(report)))!;

    expect(latin1.decode(bytes.sublist(0, 5)), '%PDF-');
    expect(bytes.length, greaterThan(1000));
  });

  testWidgets('অনেক বড় রিপোর্ট থেকেও বৈধ PDF তৈরি হয়', (tester) async {
    final report = PlotReport(
      title: 'জমির তথ্য প্রতিবেদন',
      generatedOn: 'তারিখ: ২৪/১২/২০২৬',
      owner: const ReportRow('মালিকের নাম', 'রউফ'),
      highlights: const [
        ReportHighlight('দাগ নাম্বার', '১৫'),
        ReportHighlight('জমির পরিমাণ', '৫', unit: 'শতক'),
        ReportHighlight('খতিয়ান নাম্বার', '৪৫'),
      ],
      sections: [
        ReportSection('পরিমাপের তথ্য', [
          for (var i = 0; i < 120; i++) ReportRow('দৈর্ঘ্য $i', '৪৫ ফুট'),
        ]),
      ],
      disclaimer: 'আনুমানিক হিসাব।',
      appIntro: 'ডিজিটাল আমিন',
    );

    final bytes = (await tester.runAsync(() => PlotPdfBuilder.build(report)))!;
    // পাতা ভাগের নিয়ম plot_report_layout_test.dart-এ যাচাই হয়; এখানে শুধু দেখি
    // বড় রিপোর্টেও বৈধ PDF তৈরি হয়।
    expect(latin1.decode(bytes.sublist(0, 5)), '%PDF-');
    expect(bytes.length, greaterThan(1000));
  });
}
