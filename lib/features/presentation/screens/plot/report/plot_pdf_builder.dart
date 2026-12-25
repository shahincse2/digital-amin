import 'dart:typed_data';

import 'package:bangla_pdf/widgets.dart' as pw;
import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/painting.dart' show Color;
import 'package:pdf/pdf.dart';

import 'plot_report.dart';

/// [PlotReport] থেকে A4 PDF বানায়।
///
/// সাজানো হয় প্রেস্ক্রিপশনের মতো: উপরে আমিনের পরিচিতি, তারপর শিরোনাম-তারিখ,
/// মাঝখানে বড় করে দাগ-খতিয়ান-পরিমাণ, নিচে দুই কলামে বাকি তথ্য।
///
/// `bangla_pdf` বাংলা যুক্তাক্ষর ও কার-চিহ্ন ঠিকভাবে বসায়; লেখা PDF-এ সিলেক্ট ও কপি করা যায়।
/// ফন্ট প্যাকেজের নিজের (Kalpurush) ব্যবহার হয়; বদলাতে চাইলে এই ফাইলেই বদলাতে হবে।
abstract final class PlotPdfBuilder {
  static const _margin = 32.0;
  static const _columnGap = 18.0;

  /// এর বেশি সারি হলে দুই কলামে পাতা ভেঙে যেতে পারে, তাই এক কলামে সাজানো হয়।
  static const _maxRowsForTwoColumns = 30;

  static PdfColor _pdfColor(Color color) => PdfColor.fromInt(color.toARGB32());

  static Future<Uint8List> build(PlotReport report) async {
    final style = _Style(
      primary: _pdfColor(AppColors.primaryColor),
      soft: _pdfColor(AppColors.cardColor),
      border: _pdfColor(AppColors.borderColor),
      muted: _pdfColor(AppColors.textSecondary),
    );

    final document = pw.Document(title: report.title, author: 'Digital Amin');

    document.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(_margin),
        footer: (context) => _footer(report, context, style),
        build: (context) => [
          if (report.letterhead != null) _letterhead(report.letterhead!, style),
          _titleBar(report, style),
          pw.SizedBox(height: 12),
          _highlights(report.highlights, style),
          pw.SizedBox(height: 14),
          ..._body(report.sections, style),
        ],
      ),
    );

    return document.save();
  }

  static pw.Widget _footer(
    PlotReport report,
    pw.Context context,
    _Style style,
  ) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(top: 8),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Expanded(
            child: pw.Text(
              report.disclaimer,
              style: pw.TextStyle(fontSize: 9, color: style.muted),
            ),
          ),
          pw.SizedBox(width: 12),
          pw.Text(
            '${context.pageNumber}/${context.pagesCount}'.localized,
            style: pw.TextStyle(fontSize: 9, color: style.muted),
          ),
        ],
      ),
    );
  }

  /// সবার উপরে আমিনের পরিচিতি, নিচে মোটা দাগ।
  static pw.Widget _letterhead(ReportLetterhead head, _Style style) {
    pw.Widget lines(List<String> items, pw.CrossAxisAlignment align) {
      return pw.Column(
        crossAxisAlignment: align,
        children: [
          for (final line in items)
            pw.Padding(
              padding: const pw.EdgeInsets.only(top: 2),
              child: pw.Text(line, style: const pw.TextStyle(fontSize: 10)),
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
          pw.Text(
            head.name,
            style: pw.TextStyle(fontSize: 22, color: style.primary),
          ),
          pw.SizedBox(height: 4),
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                child: lines(head.leftLines, pw.CrossAxisAlignment.start),
              ),
              pw.SizedBox(width: _columnGap),
              pw.Expanded(
                child: lines(head.rightLines, pw.CrossAxisAlignment.end),
              ),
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
          pw.Text(
            report.title,
            style: const pw.TextStyle(fontSize: 17, color: PdfColors.white),
          ),
          pw.Text(
            report.generatedOn,
            style: const pw.TextStyle(fontSize: 10, color: PdfColors.white),
          ),
        ],
      ),
    );
  }

  /// দাগ, খতিয়ান ও পরিমাণ মাঝখানে বড় করে; শেষটি (পরিমাণ) সবচেয়ে বড়।
  static pw.Widget _highlights(List<ReportHighlight> items, _Style style) {
    return pw.Container(
      width: double.infinity,
      padding: const pw.EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: pw.BoxDecoration(
        color: style.soft,
        borderRadius: pw.BorderRadius.circular(6),
        border: pw.Border.all(color: style.primary, width: 1),
      ),
      child: pw.Row(
        children: [
          for (var i = 0; i < items.length; i++)
            pw.Expanded(
              flex: i == items.length - 1 ? 3 : 2,
              child: _highlight(
                items[i],
                big: i == items.length - 1,
                style: style,
              ),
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
        pw.Text(
          item.label,
          style: pw.TextStyle(fontSize: 10, color: style.muted),
        ),
        pw.SizedBox(height: 3),
        pw.Text(
          item.value,
          textAlign: pw.TextAlign.center,
          style: pw.TextStyle(fontSize: big ? 30 : 22, color: style.primary),
        ),
        if (item.unit.isNotEmpty)
          pw.Text(item.unit, style: const pw.TextStyle(fontSize: 12)),
      ],
    );
  }

  /// প্রশাসনিক ও প্লট পরিচিতি বামে, মাপ ও ফলাফল ডানে। বেশি সারি হলে এক কলাম।
  static List<pw.Widget> _body(List<ReportSection> sections, _Style style) {
    final rowCount = sections.fold<int>(0, (sum, s) => sum + s.rows.length);

    if (sections.length < 4 || rowCount > _maxRowsForTwoColumns) {
      return [
        for (final section in sections) ..._section(section, style, wide: true),
      ];
    }

    pw.Widget column(List<ReportSection> items) => pw.Expanded(
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          for (final section in items) ..._section(section, style, wide: false),
        ],
      ),
    );

    return [
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          column(sections.sublist(0, 2)),
          pw.SizedBox(width: _columnGap),
          column(sections.sublist(2)),
        ],
      ),
    ];
  }

  /// [wide] হলে পুরো প্রস্থ (সারি আলাদা উইজেট, পাতা ভাঙতে পারে); নইলে সরু কলাম।
  static List<pw.Widget> _section(
    ReportSection section,
    _Style style, {
    required bool wide,
  }) {
    final labelWidth = wide ? 150.0 : 92.0;

    return [
      pw.SizedBox(height: 8),
      pw.Container(
        width: double.infinity,
        padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        color: style.soft,
        child: pw.Text(
          section.title,
          style: pw.TextStyle(fontSize: 12, color: style.primary),
        ),
      ),
      for (final row in section.rows)
        if (row.isHeading)
          pw.Padding(
            padding: const pw.EdgeInsets.fromLTRB(8, 6, 8, 2),
            child: pw.Text(
              row.label,
              style: pw.TextStyle(fontSize: 11, color: style.primary),
            ),
          )
        else
          pw.Container(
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
                  width: labelWidth,
                  child: pw.Text(
                    row.label,
                    style: pw.TextStyle(fontSize: 10, color: style.muted),
                  ),
                ),
                pw.Expanded(
                  child: pw.Text(
                    row.value,
                    style: const pw.TextStyle(fontSize: 11),
                  ),
                ),
              ],
            ),
          ),
    ];
  }
}

class _Style {
  const _Style({
    required this.primary,
    required this.soft,
    required this.border,
    required this.muted,
  });

  final PdfColor primary;
  final PdfColor soft;
  final PdfColor border;
  final PdfColor muted;
}
