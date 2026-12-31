import 'package:bangla_pdf_fixer/bangla_pdf_fixer.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../partition/services/quad_sketch.dart';
import 'plot_report.dart';
import 'report_drawing_pdf.dart';

/// চতুর্ভুজ জমির ছবি PDF-এ আঁকে: আসল আকারে, কোণে ক খ গ ঘ, ভেতরে ভাগের নম্বর;
/// চার বাহুর মাপ ছবির ওপরে দুই লাইনে।
abstract final class ReportQuadPdf {
  static const _maxHeight = 200.0;
  static const _legendLine = 16.0;

  static QuadSketch _sketch(ReportQuad q, double width) => QuadSketch.of(
    geometry: q.geometry,
    boundaries: q.boundaries,
    width: width,
    maxHeight: _maxHeight,
    padding: 30,
    rotated: q.rotated,
  );

  /// ছবির মোটামুটি উচ্চতা (পয়েন্টে)।
  static double height(ReportQuad q, double width) =>
      (q.note == null ? 2 : 3) * _legendLine + 4 + _sketch(q, width).height;

  static pw.Widget build(
    ReportDrawing d,
    ReportQuad q, {
    required double width,
    required PdfTextBuilder text,
    required PdfColor border,
  }) {
    final sketch = _sketch(q, width);
    final spots = sketch.letterSpots(10);
    final sides = sketch.sideSpots(16);

    pw.Widget line(String a, String b) => pw.SizedBox(
      width: width,
      height: _legendLine,
      child: text('$a  •  $b', size: 10, align: ShapedTextAlign.center),
    );

    pw.Widget cellText(int i) {
      final w = sketch.cellWidth(i);
      final cell = d.cells[i];
      if (w < 14 || (w < 30 && cell.isRemaining)) return pw.SizedBox();
      final center = sketch.center(i);
      final boxWidth = w - 4 > 90 ? 90.0 : w - 4;
      return pw.Positioned(
        left: center.$1 - boxWidth / 2,
        top: center.$2 - 7,
        child: pw.SizedBox(
          width: boxWidth,
          child: text(
            w < 40 ? '${i + 1}'.localized : cell.title,
            size: 10,
            align: ShapedTextAlign.center,
          ),
        ),
      );
    }

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        line(q.sideLabels[0], q.sideLabels[1]),
        line(q.sideLabels[2], q.sideLabels[3]),
        if (q.note != null)
          pw.SizedBox(
            width: width,
            height: _legendLine,
            child: text(q.note!, size: 10, align: ShapedTextAlign.center),
          ),
        pw.SizedBox(height: 4),
        pw.SizedBox(
          width: width,
          height: sketch.height,
          child: pw.Stack(
            overflow: pw.Overflow.visible,
            children: [
              pw.CustomPaint(
                size: PdfPoint(width, sketch.height),
                painter: (canvas, size) =>
                    _paint(canvas, size, d, sketch, border, q.diagonal),
              ),
              for (var i = 0; i < 4; i++)
                pw.Positioned(
                  left: spots[i].$1 - 10,
                  top: spots[i].$2 - 7,
                  child: pw.SizedBox(
                    width: 20,
                    child: text(
                      q.corners[i],
                      size: 11,
                      align: ShapedTextAlign.center,
                      bold: true,
                    ),
                  ),
                ),
              if (q.compass.length == 4)
                for (var i = 0; i < 4; i++)
                  pw.Positioned(
                    left: sides[i].$1 - 20,
                    top: sides[i].$2 - 6,
                    child: pw.SizedBox(
                      width: 40,
                      child: text(
                        q.compass[i],
                        size: 9,
                        align: ShapedTextAlign.center,
                      ),
                    ),
                  ),
              for (var i = 0; i < d.cells.length; i++) cellText(i),
            ],
          ),
        ),
      ],
    );
  }

  /// PDF-এর y নিচ থেকে উপরে, তাই ছবির y উল্টে নিতে হয়।
  static void _paint(
    PdfGraphics canvas,
    PdfPoint size,
    ReportDrawing d,
    QuadSketch sketch,
    PdfColor border,
    (int, int)? diagonal,
  ) {
    canvas.setStrokeColor(border);
    for (var i = 0; i < d.cells.length; i++) {
      final pts = sketch.cell(i);
      canvas
        ..setFillColor(ReportDrawingPdf.cellColor(i, d.cells[i]))
        ..setLineWidth(d.cells[i].isRemaining ? 0.8 : 1.6)
        ..moveTo(pts[0].$1, size.y - pts[0].$2);
      for (var k = 1; k < pts.length; k++) {
        canvas.lineTo(pts[k].$1, size.y - pts[k].$2);
      }
      canvas
        ..closePath()
        ..fillAndStrokePath();
    }
    final pair = diagonal;
    if (pair != null) {
      final corners = sketch.corners;
      final from = corners[pair.$1];
      final to = corners[pair.$2];
      canvas
        ..setLineWidth(0.8)
        ..setLineDashPattern([4, 3])
        ..moveTo(from.$1, size.y - from.$2)
        ..lineTo(to.$1, size.y - to.$2)
        ..strokePath()
        ..setLineDashPattern();
    }
  }
}
