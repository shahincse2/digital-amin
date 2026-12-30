import 'package:bangla_pdf_fixer/bangla_pdf_fixer.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../partition/services/partition_layout.dart';
import '../../partition/services/taper_geometry.dart';
import 'plot_report.dart';
import 'report_drawing_pdf.dart';

/// ট্রাপিজিয়াম/ত্রিভুজ আকারের ছবি PDF-এ আঁকে: উপরে ও নিচে বাহু, মাঝে ভাগের টুকরো,
/// প্রতিটি বাহুর সীমায় পিলারের দূরত্ব।
abstract final class ReportTaperPdf {
  static const _stripHeight = 92.0;
  static const _padding = 26.0;
  static const _labelWidth = 44.0;
  static const _minGap = 38.0;
  static const _labelHeight = 18.0;

  static TaperGeometry _geometry(
    ReportDrawing d,
    ReportTaper t,
    double width,
  ) => TaperGeometry.of(
    topLength: t.topLength,
    bottomLength: t.bottomLength,
    weights: [for (final c in d.cells) c.weight],
    width: width,
    padding: _padding,
  );

  static double _marksHeight(List<String> marks, List<double> xs) {
    if (marks.isEmpty) return 0;
    final rows = PartitionLayout.taperMarkRows(xs, minGap: _minGap);
    return 26.0 + 18 * rows.fold<int>(0, (a, b) => a > b ? a : b);
  }

  /// ছবির মোটামুটি উচ্চতা (পয়েন্টে)।
  static double height(ReportDrawing d, ReportTaper t, double width) {
    final g = _geometry(d, t, width);
    var total = 14.0 + _stripHeight;
    if (t.topLabel != null) total += _labelHeight;
    if (t.bottomLabel != null) total += _labelHeight;
    total += _marksHeight(t.topMarks, g.topXs);
    total += _marksHeight(t.bottomMarks, g.bottomXs);
    return total;
  }

  static pw.Widget build(
    ReportDrawing d,
    ReportTaper t, {
    required double width,
    required PdfTextBuilder text,
    required PdfColor border,
    required PdfColor muted,
  }) {
    final g = _geometry(d, t, width);

    pw.Widget label(String value) => pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 1),
      child: pw.SizedBox(
        width: width,
        height: _labelHeight - 2,
        child: text(value, size: 10, align: ShapedTextAlign.center),
      ),
    );

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        if (t.topLabel != null) label(t.topLabel!),
        _marks(t.topMarks, g.topXs, width, text, border, onTop: true),
        pw.SizedBox(
          width: width,
          height: _stripHeight,
          child: pw.Stack(
            overflow: pw.Overflow.visible,
            children: [
              pw.CustomPaint(
                size: PdfPoint(width, _stripHeight),
                painter: (canvas, size) =>
                    _paintStrips(canvas, size, d, g, border),
              ),
              for (var i = 0; i < d.cells.length; i++)
                ..._cellText(i, d.cells[i], g, text),
            ],
          ),
        ),
        _marks(t.bottomMarks, g.bottomXs, width, text, border, onTop: false),
        if (t.bottomLabel != null) label(t.bottomLabel!),
      ],
    );
  }

  /// PDF-এর y উপর থেকে নিচে নয়, নিচ থেকে উপরে; তাই উপরের বাহু `size.y`-তে।
  static void _paintStrips(
    PdfGraphics canvas,
    PdfPoint size,
    ReportDrawing d,
    TaperGeometry g,
    PdfColor border,
  ) {
    canvas.setStrokeColor(border);
    for (var i = 0; i < d.cells.length; i++) {
      canvas
        ..setFillColor(ReportDrawingPdf.cellColor(i, d.cells[i]))
        ..setLineWidth(d.cells[i].isRemaining ? 0.8 : 1.6)
        ..moveTo(g.topX(i), size.y)
        ..lineTo(g.topX(i + 1), size.y)
        ..lineTo(g.bottomX(i + 1), 0)
        ..lineTo(g.bottomX(i), 0)
        ..closePath()
        ..fillAndStrokePath();
    }
  }

  /// টুকরোর ভেতরের লেখা: চওড়া হলে নাম ও ক্ষেত্রফল, মাঝারি হলে শুধু নাম, সরু হলে কিছু না।
  static List<pw.Widget> _cellText(
    int i,
    ReportDrawingCell cell,
    TaperGeometry g,
    PdfTextBuilder text,
  ) {
    final w = g.cellWidth(i);
    if (w < 16 || (w < 34 && cell.isRemaining)) return const [];
    final boxWidth = w - 4 > 110 ? 110.0 : w - 4;
    // সরু টুকরোয় শুধু ভাগের সংখ্যা ("২"), চওড়ায় পুরো নাম।
    final title = w < 34 ? '${i + 1}'.localized : cell.title;
    return [
      pw.Positioned(
        left: g.centerX(i) - boxWidth / 2,
        top: _stripHeight / 2 - (w >= 60 ? 14 : 6),
        child: pw.SizedBox(
          width: boxWidth,
          child: pw.Column(
            children: [
              pw.SizedBox(
                width: boxWidth,
                child: text(title, size: 10, align: ShapedTextAlign.center),
              ),
              if (w >= 60 && cell.lines.isNotEmpty)
                pw.SizedBox(
                  width: boxWidth,
                  child: text(
                    cell.lines.first,
                    size: 9,
                    align: ShapedTextAlign.center,
                    bold: true,
                  ),
                ),
            ],
          ),
        ),
      ),
    ];
  }

  /// এক বাহুর সীমায় সীমায় পিলারের দূরত্ব। কাছাকাছি দুটো থাকলে পরেরটা বাহু থেকে আরেকটু দূরে।
  static pw.Widget _marks(
    List<String> marks,
    List<double> xs,
    double width,
    PdfTextBuilder text,
    PdfColor border, {
    required bool onTop,
  }) {
    if (marks.isEmpty) return pw.SizedBox(width: width);
    final rows = PartitionLayout.taperMarkRows(xs, minGap: _minGap);
    final height = 26.0 + 18 * rows.fold<int>(0, (a, b) => a > b ? a : b);

    pw.Widget mark(int i) {
      final left = (xs[i] - _labelWidth / 2).clamp(0.0, width - _labelWidth);
      final tick = pw.Container(
        width: 1.5,
        height: 6.0 + 16 * rows[i],
        color: border,
      );
      final number = pw.SizedBox(
        width: _labelWidth,
        child: text(marks[i], size: 10, align: ShapedTextAlign.center),
      );
      final inner = pw.SizedBox(
        width: _labelWidth,
        child: pw.Column(
          mainAxisSize: pw.MainAxisSize.min,
          children: onTop ? [number, tick] : [tick, number],
        ),
      );
      return onTop
          ? pw.Positioned(left: left, bottom: 0, child: inner)
          : pw.Positioned(left: left, top: 0, child: inner);
    }

    return pw.SizedBox(
      width: width,
      height: height,
      child: pw.Stack(
        overflow: pw.Overflow.visible,
        children: [for (var i = 0; i < xs.length; i++) mark(i)],
      ),
    );
  }
}
