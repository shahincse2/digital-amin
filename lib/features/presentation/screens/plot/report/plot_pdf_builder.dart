import 'dart:typed_data';

import 'package:bangla_pdf_fixer/bangla_pdf_fixer.dart';
import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/painting.dart' show Color;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'plot_pdf_font.dart';
import 'plot_report.dart';
import 'plot_report_layout.dart';
import 'report_drawing_pdf.dart';

/// [PlotReport] থেকে A4 PDF বানায়।
///
/// সাজানো হয় প্রেস্ক্রিপশনের মতো: উপরে আমিনের পরিচিতি, তারপর শিরোনাম-তারিখ,
/// মাঝখানে বড় করে দাগ-পরিমাণ-খতিয়ান (মালিকের নাম বক্সের উপরে), নিচে দুই কলামে বাকি তথ্য।
///
/// বাংলা লেখা HarfBuzz দিয়ে সাজানো হয় (`bangla_pdf_fixer`), তাই "অ্যা", যুক্তাক্ষর ও
/// কার-চিহ্ন ঠিক আসে; লেখা PDF-এ সিলেক্ট ও কপি করা যায়। ফন্ট: NotoSansBengali।
abstract final class PlotPdfBuilder {
  static const _margin = 32.0;
  static const _columnGap = 18.0;

  static const _pageHeight = 841.89; // A4
  static const _footerHeight = 45.0;

  /// উচ্চতার হিসাব মোটামুটি, তাই একটু জায়গা ছেড়ে রাখা হয়।
  static const _safety = 12.0;
  static const _labelWidth = 92.0;
  static const _narrowLabelWidth = 46.0;

  static PdfColor _pdfColor(Color color) => PdfColor.fromInt(color.toARGB32());

  static Future<Uint8List> build(PlotReport report) async {
    final style = _Style(
      font: await PlotPdfFont.load(),
      boldFont: await PlotPdfFont.loadBold(),
      primary: _pdfColor(AppColors.primaryColor),
      soft: _pdfColor(AppColors.cardColor),
      border: _pdfColor(AppColors.borderColor),
      muted: _pdfColor(AppColors.textSecondary),
    );

    final document = pw.Document(title: report.title, author: 'Digital Amin');

    final head = report.letterhead;
    final drawing = report.drawing;
    final headerHeight =
        _headerHeight(head) +
        (drawing == null
            ? 0
            : ReportDrawingPdf.height(
                drawing,
                width: PdfPageFormat.a4.width - 2 * _margin,
              ));
    const bodyArea = _pageHeight - 2 * _margin - _footerHeight - _safety;

    final pages = ReportLayout.paginate(
      report.sections,
      firstPageHeight: bodyArea - headerHeight,
      laterPageHeight: bodyArea,
    );

    for (var i = 0; i < pages.length; i++) {
      document.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.all(_margin),
          build: (context) => pw.Stack(
            fit: pw.StackFit.expand,
            children: [
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  // আমিনের পরিচিতি, শিরোনাম ও বড় বক্স শুধু প্রথম পাতায়।
                  if (i == 0) ...[
                    if (head != null) _letterhead(head, style),
                    _titleBar(report, style),
                    pw.SizedBox(height: 12),
                    _owner(report.owner, style),
                    _highlights(report.highlights, style),
                    pw.SizedBox(height: 14),
                    if (drawing != null)
                      ReportDrawingPdf.build(
                        drawing,
                        width: PdfPageFormat.a4.width - 2 * _margin,
                        text: style.text,
                        border: PdfColors.black,
                        muted: style.muted,
                      ),
                  ],
                  pw.Expanded(
                    child: pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        _column(pages[i].left, style),
                        pw.SizedBox(width: _columnGap),
                        _column(
                          pages[i].right,
                          style,
                          topInset: pages[i].rightInset,
                        ),
                      ],
                    ),
                  ),
                  _footer(report, i + 1, pages.length, style),
                ],
              ),
              // সবার উপরে, খুব হালকা স্বচ্ছতায়: রঙিন ঘরের উপরেও দেখা যায়, লেখা পড়তে বাধা দেয় না।
              _watermark(style.primary),
            ],
          ),
        ),
      );
    }

    return document.save();
  }

  /// প্রতিটি পাতার মাঝখানে হালকা তির্যক "Digital Amin" লেখা (সবার উপরে, স্বচ্ছ)।
  ///
  /// শুধু ইংরেজি অক্ষর, তাই সাধারণ `pw.Text` যথেষ্ট।
  static pw.Widget _watermark(PdfColor color) {
    return pw.Center(
      child: pw.Opacity(
        opacity: 0.1,
        child: pw.Transform.rotate(
          angle: 0.6,
          child: pw.Text(
            'Digital Amin',
            style: pw.TextStyle(fontSize: 64, color: color),
          ),
        ),
      ),
    );
  }

  /// প্রথম পাতার উপরের অংশের (আমিনের পরিচিতি + শিরোনাম + বড় বক্স) মোটামুটি উচ্চতা।
  static double _headerHeight(ReportLetterhead? head) {
    const withoutLetterhead = 146.0;
    if (head == null) return withoutLetterhead;

    final lines = head.leftLines.length > head.rightLines.length
        ? head.leftLines.length
        : head.rightLines.length;
    return withoutLetterhead + 53 + 14.0 * lines;
  }

  static pw.Widget _column(
    List<ReportAtom> atoms,
    _Style style, {
    double topInset = 0,
  }) {
    return pw.Expanded(
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          if (topInset > 0) pw.SizedBox(height: topInset),
          for (final atom in atoms) _atom(atom, style),
        ],
      ),
    );
  }

  static pw.Widget _atom(ReportAtom atom, _Style style) {
    switch (atom.kind) {
      case ReportAtomKind.title:
        return pw.Padding(
          padding: const pw.EdgeInsets.only(top: 8),
          child: pw.Container(
            width: double.infinity,
            padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            color: style.soft,
            child: style.text(atom.label, size: 12, color: style.primary),
          ),
        );
      case ReportAtomKind.heading:
        return pw.Padding(
          padding: const pw.EdgeInsets.fromLTRB(8, 6, 8, 2),
          child: style.text(atom.label, color: style.primary),
        );
      case ReportAtomKind.row:
        return pw.Container(
          width: double.infinity,
          padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: pw.BoxDecoration(
            border: pw.Border(
              bottom: pw.BorderSide(color: style.border, width: 0.5),
            ),
          ),
          child: pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.SizedBox(
                // বড় করা সারিতে (ভাগের তালিকা) নামের ঘর সরু, মানের জন্য বেশি জায়গা।
                width: atom.emphasizeFirstLine
                    ? _narrowLabelWidth
                    : _labelWidth,
                child: style.text(atom.label, size: 10, color: style.muted),
              ),
              pw.Expanded(child: _value(atom, style)),
            ],
          ),
        );
    }
  }

  /// সারির মান। [ReportAtom.emphasizeFirstLine] হলে প্রথম লাইন বড়, মোটা ও সবুজ।
  static pw.Widget _value(ReportAtom atom, _Style style) {
    final value = atom.value;
    final cut = value.indexOf('\n');
    if (!atom.emphasizeFirstLine || cut < 0) {
      return style.text(value, bold: atom.emphasizeFirstLine);
    }
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        style.text(
          value.substring(0, cut),
          size: 12.5,
          color: style.primary,
          bold: true,
        ),
        style.text(value.substring(cut + 1)),
      ],
    );
  }

  /// নিচে: সতর্কতা মাঝখানে, তার নিচে দাগ, তারপর অ্যাপের পরিচিতি ও পাতা নম্বর।
  static pw.Widget _footer(
    PlotReport report,
    int pageNumber,
    int pageCount,
    _Style style,
  ) {
    return pw.Column(
      children: [
        pw.SizedBox(
          width: double.infinity,
          child: style.text(
            report.disclaimer,
            size: 9,
            color: style.muted,
            align: ShapedTextAlign.center,
          ),
        ),
        pw.SizedBox(height: 4),
        pw.Container(height: 2, color: style.primary),
        pw.SizedBox(height: 4),
        pw.Row(
          children: [
            pw.SizedBox(width: 40),
            pw.Expanded(
              child: style.text(
                report.appIntro,
                size: 9,
                color: style.muted,
                align: ShapedTextAlign.center,
              ),
            ),
            pw.SizedBox(
              width: 40,
              child: style.text(
                '$pageNumber/$pageCount'.localized,
                size: 9,
                color: style.muted,
                align: ShapedTextAlign.end,
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// সবার উপরে আমিনের পরিচিতি, নিচে মোটা দাগ।
  static pw.Widget _letterhead(ReportLetterhead head, _Style style) {
    pw.Widget lines(List<String> items, ShapedTextAlign align) {
      return pw.Column(
        crossAxisAlignment: align == ShapedTextAlign.end
            ? pw.CrossAxisAlignment.end
            : pw.CrossAxisAlignment.start,
        children: [
          for (final line in items)
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 2),
              child: style.text(line, size: 10, align: align),
            ),
        ],
      );
    }

    return pw.Container(
      width: double.infinity,
      margin: const pw.EdgeInsets.only(bottom: 12),
      padding: const pw.EdgeInsets.only(bottom: 8),
      decoration: pw.BoxDecoration(
        border: pw.Border(
          bottom: pw.BorderSide(color: style.primary, width: 2),
        ),
      ),
      child: pw.Column(
        children: [
          pw.SizedBox(
            width: double.infinity,
            child: style.text(
              head.name,
              size: 22,
              color: style.primary,
              bold: true,
              align: ShapedTextAlign.center,
            ),
          ),
          pw.SizedBox(height: 4),
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(child: lines(head.leftLines, ShapedTextAlign.start)),
              pw.SizedBox(width: _columnGap),
              pw.Expanded(child: lines(head.rightLines, ShapedTextAlign.end)),
            ],
          ),
        ],
      ),
    );
  }

  /// শিরোনাম বামে, তারিখ ডানে।
  static pw.Widget _titleBar(PlotReport report, _Style style) {
    return pw.Container(
      width: double.infinity,
      padding: const pw.EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: pw.BoxDecoration(
        color: style.primary,
        borderRadius: pw.BorderRadius.circular(6),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          style.text(
            report.title,
            size: 17,
            color: PdfColors.white,
            bold: true,
          ),
          if (report.subtitle != null)
            style.text(
              report.subtitle!,
              size: 12,
              color: PdfColors.white,
              bold: true,
            ),
          style.text(report.generatedOn, size: 10, color: PdfColors.white),
        ],
      ),
    );
  }

  /// মালিকের নাম, বড় বক্সের উপরে মাঝখানে।
  static pw.Widget _owner(ReportRow owner, _Style style) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 6),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.center,
        children: [
          style.text('${owner.label}: ', color: style.muted),
          style.text(owner.value, size: 16, color: style.primary),
        ],
      ),
    );
  }

  /// দাগ, পরিমাণ ও খতিয়ান বড় করে; মাঝের (পরিমাণ) সবচেয়ে বড়।
  static pw.Widget _highlights(List<ReportHighlight> items, _Style style) {
    final middle = items.length ~/ 2;
    return pw.Container(
      width: double.infinity,
      padding: const pw.EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      decoration: pw.BoxDecoration(
        color: style.soft,
        borderRadius: pw.BorderRadius.circular(6),
        border: pw.Border.all(color: style.primary),
      ),
      child: pw.Row(
        children: [
          for (var i = 0; i < items.length; i++)
            pw.Expanded(
              flex: i == middle ? 3 : 2,
              child: _highlight(items[i], big: i == middle, style: style),
            ),
        ],
      ),
    );
  }

  static pw.Widget _highlight(
    ReportHighlight item, {
    required bool big,
    required _Style style,
  }) {
    return pw.Column(
      children: [
        pw.SizedBox(
          width: double.infinity,
          child: style.text(
            item.unit.isEmpty ? item.label : '${item.label}: ${item.unit}',
            size: 10,
            color: style.muted,
            align: ShapedTextAlign.center,
          ),
        ),
        pw.SizedBox(
          width: double.infinity,
          child: style.text(
            item.value,
            size: big ? 24 : 18,
            color: style.primary,
            bold: true,
            align: ShapedTextAlign.center,
          ),
        ),
      ],
    );
  }
}

class _Style {
  const _Style({
    required this.font,
    required this.boldFont,
    required this.primary,
    required this.soft,
    required this.border,
    required this.muted,
  });

  final ShapedFont font;
  final ShapedFont boldFont;
  final PdfColor primary;
  final PdfColor soft;
  final PdfColor border;
  final PdfColor muted;

  /// বাংলা লেখা (HarfBuzz দিয়ে সাজানো)। [color] না দিলে কালো; [bold] হলে মোটা ফন্ট।
  pw.Widget text(
    String value, {
    double size = 11,
    PdfColor color = PdfColors.black,
    ShapedTextAlign align = ShapedTextAlign.start,
    bool bold = false,
  }) {
    return BanglaText(
      value,
      font: bold ? boldFont : font,
      fontSize: size,
      color: color,
      align: align,
    );
  }
}
