import 'plot_report.dart';

/// কলামে বসানোর ছোট একটি টুকরো: সেকশনের শিরোনাম, উপশিরোনাম বা একটি সারি।
class ReportAtom {
  const ReportAtom.title(this.label)
    : value = '',
      emphasizeFirstLine = false,
      kind = ReportAtomKind.title;
  const ReportAtom.heading(this.label)
    : value = '',
      emphasizeFirstLine = false,
      kind = ReportAtomKind.heading;

  const ReportAtom.row(
    this.label,
    this.value, {
    this.emphasizeFirstLine = false,
  }) : kind = ReportAtomKind.row;

  final ReportAtomKind kind;
  final String label;
  final String value;
  final bool emphasizeFirstLine;

  /// সরু কলামে এই টুকরোর মোটামুটি উচ্চতা (পয়েন্টে)।
  double get height {
    switch (kind) {
      case ReportAtomKind.title:
        return 36; // ওপরের ফাঁক + শিরোনামের বার
      case ReportAtomKind.heading:
        return 24;
      case ReportAtomKind.row:
        final valueLines = value
            .split('\n')
            .fold<int>(0, (sum, line) => sum + 1 + line.length ~/ 24);
        final labelLines = 1 + label.length ~/ 16;
        final lines = valueLines > labelLines ? valueLines : labelLines;
        // বড় করা প্রথম লাইন একটু বেশি জায়গা নেয়।
        return 22 + 13.0 * (lines - 1) + (emphasizeFirstLine ? 3 : 0);
    }
  }
}

enum ReportAtomKind { title, heading, row }

/// একটি পাতার দুই কলাম (বাম, ডান)।
class ReportPageColumns {
  final left = <ReportAtom>[];
  final right = <ReportAtom>[];
}

/// সেকশনগুলো খবরের কাগজের মতো সাজায়: বাম কলাম ভরে → ডান কলাম → পরের পাতার বাম কলাম …
abstract final class ReportLayout {
  /// [firstPageHeight] প্রথম পাতার তথ্য-অংশের উচ্চতা (উপরের আমিনের পরিচিতি, শিরোনাম ও
  /// বড় বক্স বাদে), [laterPageHeight] পরের পাতাগুলোর।
  ///
  /// একটি সেকশনের শিরোনাম কখনো কলামের শেষে একা পড়ে না।
  static List<ReportPageColumns> paginate(
    List<ReportSection> sections, {
    required double firstPageHeight,
    required double laterPageHeight,
  }) {
    final atoms = <ReportAtom>[
      for (final section in sections) ...[
        ReportAtom.title(section.title),
        for (final row in section.rows)
          row.isHeading
              ? ReportAtom.heading(row.label)
              : ReportAtom.row(
                  row.label,
                  row.value,
                  emphasizeFirstLine: row.emphasizeFirstLine,
                ),
      ],
    ];

    final pages = [ReportPageColumns()];
    var onLeft = true;
    var used = 0.0;
    var limit = firstPageHeight;

    void nextColumn() {
      if (onLeft) {
        onLeft = false;
      } else {
        pages.add(ReportPageColumns());
        onLeft = true;
        limit = laterPageHeight;
      }
      used = 0;
    }

    for (var i = 0; i < atoms.length; i++) {
      final atom = atoms[i];
      final isLast = i == atoms.length - 1;
      final need =
          atom.height +
          (atom.kind == ReportAtomKind.title && !isLast
              ? atoms[i + 1].height
              : 0);

      if (used > 0 && used + need > limit) nextColumn();

      (onLeft ? pages.last.left : pages.last.right).add(atom);
      used += atom.height;
    }

    return pages;
  }
}
