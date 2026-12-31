import 'package:bangla_pdf_fixer/bangla_pdf_fixer.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../partition/services/partition_layout.dart';
import 'plot_report.dart';
import 'report_quad_pdf.dart';
import 'report_taper_pdf.dart';

/// PDF-এ বাংলা লেখা বসানোর কাজ (রিপোর্টের নিজস্ব `_Style.text` এখানে পাঠানো হয়)।
typedef PdfTextBuilder =
    pw.Widget Function(
      String value, {
      double size,
      PdfColor color,
      ShapedTextAlign align,
      bool bold,
    });

/// [ReportDrawing] থেকে PDF-এর ছবি আঁকে: অনুপাতে ঘর, ভেতরে ক্ষেত্রফল, পাশে মাপ ও
/// সীমায় সীমায় পিলারের দূরত্ব।
abstract final class ReportDrawingPdf {
  /// ছবির মোট উচ্চতা বেঁধে রাখা হয়, যাতে প্রথম পাতার হিসাব ঠিক থাকে।
  static const _totalHeight = 260.0;
  static const _minBox = 40.0;
  static const _horizontalBox = 84.0;
  static const _palette = [
    PdfColor(0.78, 0.93, 0.86),
    PdfColor(0.80, 0.90, 0.97),
    PdfColor(0.97, 0.91, 0.78),
  ];
  static const _remaining = PdfColor(0.88, 0.89, 0.88);

  static bool _hasCut(ReportDrawing d) =>
      d.cells.any((cell) => cell.cutLabel != null);
  static bool _hasMarks(ReportDrawing d) =>
      d.marks.length == d.cells.length + 1;

  static List<double> _xs(ReportDrawing d, double width) {
    final flexes = [for (final c in d.cells) _flex(c)];
    final totalFlex = flexes.fold<int>(0, (sum, f) => sum + f);
    final xs = <double>[0];
    for (final f in flexes) {
      xs.add(xs.last + width * f / totalFlex);
    }
    return xs;
  }

  static int _flex(ReportDrawingCell c) =>
      (c.weight * 1000).round().clamp(1, 1000);

  static bool _lowered(ReportDrawing d, double width) =>
      _markRows(_xs(d, width)).contains(1);

  /// ক্যাপশন ([ReportDrawing.note]) সংখ্যাগুলোর সারির ফাঁকায় বসাতে পারলে সেই জায়গা।
  static ({double left, double width})? _captionSlot(
    ReportDrawing d,
    double width,
  ) {
    if (d.note == null || !d.isHorizontal || !_hasMarks(d)) return null;
    final xs = _xs(d, width);
    return PartitionLayout.captionSlot(
      xs,
      _markRows(xs),
      edge: 38,
      half: 22,
      minWidth: 130,
    );
  }

  static bool _noteInRow(ReportDrawing d, double width) =>
      _captionSlot(d, width) != null;

  static List<double> _heights(ReportDrawing d) => [
    for (final cell in d.cells)
      (_totalHeight * cell.weight).clamp(_minBox, _totalHeight),
  ];

  /// ছবির মোটামুটি উচ্চতা (পয়েন্টে), নিচের নোটসহ।
  static double height(ReportDrawing d, {required double width}) {
    final quad = d.quad;
    if (quad != null) return ReportQuadPdf.height(quad, width);
    final taper = d.taper;
    if (taper != null) return ReportTaperPdf.height(d, taper, width);
    var total = 14.0;
    if (d.header != null) total += 20;
    if (d.note != null && !_noteInRow(d, width)) total += 22;
    if (d.isHorizontal) {
      total += _horizontalBox;
      if (_hasCut(d)) total += 20;
      if (_hasMarks(d)) total += _lowered(d, width) ? 52 : 32;
    } else {
      total += _heights(d).fold<double>(0, (a, b) => a + b);
    }
    return total;
  }

  static pw.Widget build(
    ReportDrawing d, {
    required double width,
    required PdfTextBuilder text,
    required PdfColor border,
    required PdfColor muted,
  }) {
    final quad = d.quad;
    if (quad != null) {
      return pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 14),
        child: ReportQuadPdf.build(
          d,
          quad,
          width: width,
          text: text,
          border: border,
        ),
      );
    }
    final taper = d.taper;
    if (taper != null) {
      return pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 14),
        child: ReportTaperPdf.build(
          d,
          taper,
          width: width,
          text: text,
          border: border,
          muted: muted,
        ),
      );
    }
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 14),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          if (d.header != null)
            pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 6),
              child: text(d.header!, size: 11),
            ),
          if (d.isHorizontal)
            _horizontal(d, width, text, border, muted)
          else
            _vertical(d, text, border),
          if (d.note != null && !_noteInRow(d, width))
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 6),
              child: text(d.note!, size: 9, color: muted),
            ),
        ],
      ),
    );
  }

  /// ঘরের রং (সব আকারের ছবিতে একই)।
  static PdfColor cellColor(int index, ReportDrawingCell cell) =>
      cell.isRemaining ? _remaining : _palette[index % _palette.length];

  static pw.Widget _box(
    int index,
    ReportDrawingCell cell,
    PdfTextBuilder text,
    PdfColor border, {
    double? height,
  }) {
    return pw.Container(
      height: height,
      width: double.infinity,
      padding: const pw.EdgeInsets.all(3),
      decoration: pw.BoxDecoration(
        color: cellColor(index, cell),
        border: pw.Border.all(
          color: border,
          width: cell.isRemaining ? 0.8 : 1.6,
        ),
      ),
      child: pw.Column(
        mainAxisAlignment: pw.MainAxisAlignment.center,
        children: [
          pw.SizedBox(
            width: double.infinity,
            child: text(cell.title, size: 10, align: ShapedTextAlign.center),
          ),
          // প্রথম লাইন (ইউজারের বাছা একক) মোটা।
          for (var i = 0; i < cell.lines.length; i++)
            pw.SizedBox(
              width: double.infinity,
              child: text(
                cell.lines[i],
                size: 9,
                align: ShapedTextAlign.center,
                bold: i == 0,
              ),
            ),
        ],
      ),
    );
  }

  static pw.Widget _horizontal(
    ReportDrawing d,
    double width,
    PdfTextBuilder text,
    PdfColor border,
    PdfColor muted,
  ) {
    int flex(ReportDrawingCell c) => _flex(c);

    // ঘরের সীমার x-অবস্থান (পিলারের লেখা বসাতে)।
    final xs = _xs(d, width);
    final slot = _captionSlot(d, width);

    // দুটি লেখা খুব কাছে হলে পরেরটা এক ধাপ নিচে বসে।
    final rows = _markRows(xs);
    final lowered = rows.contains(1);

    return pw.Column(
      children: [
        if (_hasCut(d))
          pw.Row(
            children: [
              for (final cell in d.cells)
                pw.Expanded(
                  flex: flex(cell),
                  child: pw.Padding(
                    padding: const pw.EdgeInsets.only(bottom: 4),
                    child: text(
                      cell.cutLabel ?? '',
                      size: 10,
                      align: ShapedTextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        pw.Row(
          children: [
            for (var i = 0; i < d.cells.length; i++)
              pw.Expanded(
                flex: flex(d.cells[i]),
                child: _box(
                  i,
                  d.cells[i],
                  text,
                  border,
                  height: _horizontalBox,
                ),
              ),
          ],
        ),
        if (_hasMarks(d))
          pw.SizedBox(
            height: lowered ? 52 : 32,
            width: width,
            child: pw.Stack(
              overflow: pw.Overflow.visible,
              children: [
                for (var i = 0; i < xs.length; i++)
                  _mark(i, rows[i], xs, width, d, text, border),
                if (slot != null)
                  pw.Positioned(
                    left: slot.left,
                    top: 8,
                    child: pw.SizedBox(
                      width: slot.width,
                      child: text(
                        d.note!,
                        size: 8.5,
                        color: muted,
                        align: ShapedTextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  /// প্রতিটি লেখার সারি (০ = উপরে, ১ = নিচে): আগেরটার খুব কাছে হলে নিচে।
  static List<int> _markRows(List<double> xs) {
    const minGap = 46.0;
    final rows = <int>[];
    for (var i = 0; i < xs.length; i++) {
      final close = i > 0 && xs[i] - xs[i - 1] < minGap && rows[i - 1] == 0;
      rows.add(close ? 1 : 0);
    }
    return rows;
  }

  /// সীমার একটি দূরত্ব-লেখা। প্রথমটি বাঁ ধার ঘেঁষে, শেষটি ডান ধার ঘেঁষে বসে,
  /// যাতে পাতার প্রান্তে কাটা না পড়ে; বাকিগুলো সীমার ঠিক নিচে মাঝখানে।
  static pw.Widget _mark(
    int i,
    int row,
    List<double> xs,
    double width,
    ReportDrawing d,
    PdfTextBuilder text,
    PdfColor border,
  ) {
    const labelWidth = 50.0;
    final isFirst = i == 0;
    final isLast = i == xs.length - 1;
    final left = isFirst
        ? 0.0
        : isLast
        ? width - labelWidth
        : xs[i] - labelWidth / 2;
    final cross = isFirst
        ? pw.CrossAxisAlignment.start
        : isLast
        ? pw.CrossAxisAlignment.end
        : pw.CrossAxisAlignment.center;
    final align = isFirst
        ? ShapedTextAlign.start
        : isLast
        ? ShapedTextAlign.end
        : ShapedTextAlign.center;

    return pw.Positioned(
      left: left,
      top: 0,
      child: pw.SizedBox(
        width: labelWidth,
        child: pw.Column(
          crossAxisAlignment: cross,
          children: [
            pw.Container(width: 1.5, height: row == 0 ? 8 : 26, color: border),
            pw.SizedBox(
              width: labelWidth,
              child: text(d.marks[i], size: 10, align: align),
            ),
          ],
        ),
      ),
    );
  }

  static pw.Widget _vertical(
    ReportDrawing d,
    PdfTextBuilder text,
    PdfColor border,
  ) {
    final heights = _heights(d);
    final hasMarks = _hasMarks(d);

    pw.Widget tick(String value) => pw.Row(
      children: [
        pw.Container(width: 10, height: 1.5, color: border),
        pw.SizedBox(width: 3),
        text(value, size: 10),
      ],
    );

    return pw.Column(
      children: [
        for (var i = 0; i < d.cells.length; i++)
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                child: _box(i, d.cells[i], text, border, height: heights[i]),
              ),
              pw.SizedBox(
                width: 100,
                height: heights[i],
                child: pw.Stack(
                  overflow: pw.Overflow.visible,
                  children: [
                    if (hasMarks)
                      pw.Positioned(left: 4, top: -6, child: tick(d.marks[i])),
                    if (d.cells[i].cutLabel != null)
                      pw.Positioned(
                        left: 14,
                        top: heights[i] / 2 - 7,
                        child: text(d.cells[i].cutLabel!, size: 10),
                      ),
                    if (hasMarks && i == d.cells.length - 1)
                      pw.Positioned(
                        left: 4,
                        bottom: -6,
                        child: tick(d.marks[i + 1]),
                      ),
                  ],
                ),
              ),
            ],
          ),
      ],
    );
  }
}
