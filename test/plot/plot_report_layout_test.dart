import 'package:digital_amin/features/presentation/screens/plot/report/plot_report.dart';
import 'package:digital_amin/features/presentation/screens/plot/report/plot_report_layout.dart';
import 'package:flutter_test/flutter_test.dart';

ReportSection _section(String title, int rows) => ReportSection(title, [
  for (var i = 0; i < rows; i++) ReportRow('লেবেল $i', 'মান $i'),
]);

void main() {
  test('ছোট রিপোর্ট এক পাতার বাম কলামেই থাকে', () {
    final pages = ReportLayout.paginate(
      [_section('ক', 3)],
      firstPageHeight: 400,
      laterPageHeight: 600,
    );

    expect(pages, hasLength(1));
    expect(pages.first.left, hasLength(4));
    expect(pages.first.right, isEmpty);
  });

  test('বাম কলাম ভরলে ডানে, তারপর পরের পাতার বামে যায়', () {
    final pages = ReportLayout.paginate(
      [_section('ক', 60)],
      firstPageHeight: 200,
      laterPageHeight: 200,
    );

    expect(pages.length, greaterThan(1));
    expect(pages.first.left, isNotEmpty);
    expect(pages.first.right, isNotEmpty);
    expect(pages[1].left, isNotEmpty);
    // প্রতিটি সারি ঠিক একবার বসে।
    final total = pages.fold<int>(
      0,
      (sum, p) => sum + p.left.length + p.right.length,
    );
    expect(total, 61);
  });

  test('কোনো কলামের শেষে সেকশনের শিরোনাম একা পড়ে না', () {
    final pages = ReportLayout.paginate(
      [_section('ক', 7), _section('খ', 5)],
      firstPageHeight: 200,
      laterPageHeight: 200,
    );

    for (final page in pages) {
      for (final column in [page.left, page.right]) {
        if (column.isEmpty) continue;
        expect(column.last.kind, isNot(ReportAtomKind.title));
      }
    }
  });

  test(
    'প্রথম লাইন বড় করা সারি পাতায় ঠিকমতো পৌঁছায় ও একটু বেশি জায়গা নেয়',
    () {
      final pages = ReportLayout.paginate(
        [
          const ReportSection('ক', [
            ReportRow('অংশ ১', 'এক\nদুই', emphasizeFirstLine: true),
            ReportRow('অংশ ২', 'এক\nদুই'),
          ]),
        ],
        firstPageHeight: 400,
        laterPageHeight: 600,
      );

      final rows = pages.first.left.where((a) => a.kind == ReportAtomKind.row);
      expect(rows.first.emphasizeFirstLine, isTrue);
      expect(rows.last.emphasizeFirstLine, isFalse);
      expect(rows.first.height, rows.last.height + 3);
    },
  );
  test('ডান কলামের সারি বামের প্রথম সারির সঙ্গে এক লাইনে শুরু হয়', () {
    final pages = ReportLayout.paginate(
      [_section('ক', 8)],
      firstPageHeight: 200,
      laterPageHeight: 200,
    );

    expect(pages.first.left.first.kind, ReportAtomKind.title);
    expect(pages.first.right.first.kind, ReportAtomKind.row);
    expect(pages.first.rightInset, pages.first.left.first.height);
  });

  test('ডানে নতুন সেকশন শুরু হলে ফাঁক রাখা হয় না', () {
    final pages = ReportLayout.paginate(
      [_section('ক', 3), _section('খ', 2)],
      firstPageHeight: 120,
      laterPageHeight: 120,
    );

    expect(pages.first.right.first.kind, ReportAtomKind.title);
    expect(pages.first.rightInset, 0);
  });
}
