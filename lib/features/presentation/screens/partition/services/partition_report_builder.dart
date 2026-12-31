import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/core/utils/digit_style.dart';

import '../../amin_profile/models/amin_profile.dart';
import '../../converter/services/land_converter_service.dart';
import '../../plot/report/plot_report.dart';
import '../../plot/report/report_letterhead.dart';
import '../models/partition_cell.dart';
import '../models/partition_focus.dart';
import '../models/partition_result.dart';
import '../models/partition_shape.dart';
import '../models/partition_side.dart';
import '../models/quad_start.dart';
import 'partition_cells.dart';
import 'partition_layout.dart';
import 'partition_taper_text.dart';
import 'partition_text.dart';
import 'quad_geometry.dart';

/// বাটোয়ারার ফল থেকে PDF/লেখার রিপোর্ট বানায়। লেখায় ইউজারের বাছা একক ([focus]) আগে আসে।
abstract final class PartitionReportBuilder {
  static const fileName = 'partition.pdf';

  static PlotReport build({
    required AminProfile profile,
    required DateTime now,
    required PartitionResult result,
    required LandConverterService converter,
    required PartitionSide side,
    PartitionFocus focus = const PartitionFocus(),
  }) {
    final l10n = appL10n;
    final date = '${now.day}/${now.month}/${now.year}'.localized;
    final totalUnit = focus.total;
    final totalPer = converter.squareFeetPer(totalUnit);
    String inTotalUnit(double sqft) => PartitionText.number(sqft / totalPer);
    String amount(double sqft) =>
        PartitionText.amount(sqft, converter, focus: totalUnit);

    final rest = result.remainingSquareFeet;
    final restLabel = result.isOver
        ? l10n.partitionOverTitle
        : l10n.partitionRemainingTitle;

    final cells = PartitionCells.build(l10n, result, focus);

    return PlotReport(
      title: l10n.partitionTitle,
      generatedOn: l10n.reportDate(date),
      subtitle: l10n.partitionPartners('${result.shares.length}'.localized),
      letterhead: ReportLetterheadBuilder.from(profile),
      owner: ReportRow(
        l10n.partitionTotalTitle,
        amount(result.totalSquareFeet),
      ),
      highlights: [
        ReportHighlight(
          l10n.partitionGivenTitle,
          inTotalUnit(result.usedSquareFeet),
          unit: totalUnit.shortLabel,
        ),
        ReportHighlight(
          l10n.partitionTotalTitle,
          inTotalUnit(result.totalSquareFeet),
          unit: totalUnit.shortLabel,
        ),
        ReportHighlight(
          restLabel,
          inTotalUnit(rest.abs()),
          unit: totalUnit.shortLabel,
        ),
      ],
      sections: [
        ReportSection(l10n.partitionSharesTitle, [
          for (final cell in cells)
            ReportRow(
              cell.title,
              _cellText(
                cell,
                side,
                converter,
                result.shape,
                result.quadStart,
                result.quadFlip,
              ),
              emphasizeFirstLine: true,
            ),
        ]),
      ],
      disclaimer: l10n.partitionDisclaimer,
      appIntro: l10n.reportAppIntro,
      drawing: result.shape == PartitionShape.rectangle
          ? _drawing(cells, result, converter, side)
          : _taperDrawing(cells, result, converter),
    );
  }

  static String _fixedWord(PartitionSide side) => side == PartitionSide.width
      ? appL10n.partitionWordWidth
      : appL10n.partitionWordLength;

  /// প্রথম লাইনে ফোকাস এককে পরিমাণ; মাপ জানা থাকলে কাটার মাপ ও পিলারের জায়গা;
  /// শেষ লাইনে অন্য এককগুলো।
  static String _cellText(
    PartitionCell cell,
    PartitionSide side,
    LandConverterService converter,
    PartitionShape shape,
    QuadStart quadStart,
    bool quadFlip,
  ) {
    final l10n = appL10n;
    final lines = [
      PartitionText.value(cell.squareFeet, cell.focusUnit, converter),
    ];

    if (shape != PartitionShape.rectangle) {
      lines
        ..addAll(
          PartitionTaperText.lines(l10n, cell, shape, quadStart, quadFlip),
        )
        ..add(PartitionText.others(cell.squareFeet, cell.focusUnit, converter));
      return lines.join('\n');
    }

    final cut = cell.cutFeet;
    final start = cell.startFeet;
    final end = cell.endFeet;
    if (cut != null && start != null && end != null) {
      final cutWord = side == PartitionSide.width
          ? l10n.partitionWordLength
          : l10n.partitionWordWidth;
      lines.add(
        l10n.partitionReportSize(
          cutWord,
          PartitionText.number(cut),
          PartitionText.number(start),
          PartitionText.number(end),
        ),
      );
    }

    lines.add(PartitionText.others(cell.squareFeet, cell.focusUnit, converter));
    return lines.join('\n');
  }

  /// ট্রাপিজিয়াম/ত্রিভুজের ছবি: উপরে ১ম বাহু, নিচে ২য় বাহু (বা ভূমি), মাঝে টুকরো।
  static ReportDrawing _taperDrawing(
    List<PartitionCell> cells,
    PartitionResult result,
    LandConverterService converter,
  ) {
    final l10n = appL10n;
    final a = result.sideAFeet;
    final b = result.sideBFeet ?? 0;
    final shape = result.shape;
    final quad = result.quad;

    List<String> marks(bool first) {
      final values = first
          ? [cells.first.startFeet, for (final c in cells) c.endFeet]
          : [cells.first.startBFeet, for (final c in cells) c.endBFeet];
      if (cells.isEmpty || values.any((v) => v == null)) return const [];
      return [for (final v in values) PartitionText.number(v!)];
    }

    return ReportDrawing(
      isHorizontal: true,
      quad: quad == null
          ? null
          : _quadSketch(
              cells,
              quad,
              result.quadStart,
              result.quadFlip,
              result.quadDiagonalIsBd,
              result.sideAFeet ?? quad.ab,
            ),
      taper: quad != null
          ? null
          : ReportTaper(
              topLength: a ?? 0,
              bottomLength: b,
              topMarks: a == null ? const [] : marks(true),
              bottomMarks: marks(false),
              topLabel: a == null
                  ? null
                  : PartitionTaperText.sideLabel(
                      l10n,
                      PartitionTaperText.firstName(l10n, shape),
                      a,
                    ),
              bottomLabel: PartitionTaperText.sideLabel(
                l10n,
                PartitionTaperText.secondName(l10n, shape),
                b,
              ),
            ),
      cells: [
        for (final cell in cells)
          ReportDrawingCell(
            title: cell.title,
            weight: cell.taperWeight,
            isRemaining: cell.isRemaining,
            lines: [
              PartitionText.value(cell.squareFeet, cell.focusUnit, converter),
              PartitionText.value(
                cell.squareFeet,
                PartitionText.partner(cell.focusUnit),
                converter,
              ),
            ],
          ),
      ],
    );
  }

  static ReportQuad _quadSketch(
    List<PartitionCell> cells,
    QuadGeometry quad,
    QuadStart start,
    bool flip,
    bool diagonalIsBd,
    double frameSide,
  ) {
    final l10n = appL10n;
    return ReportQuad(
      geometry: quad,
      boundaries: PartitionCells.quadBoundaries(
        cells,
        frameSide,
        reversed: start.reversedWith(flip: flip),
      ),
      note: PartitionTaperText.quadNote(l10n, start, flip: flip),
      sideLabels: PartitionTaperText.quadSideLabels(l10n, quad),
      corners: PartitionTaperText.quadCorners(l10n),
      diagonal: PartitionTaperText.quadDiagonalPair(isBd: diagonalIsBd),
      rotated: start.isRotated,
      compass: PartitionTaperText.quadCompass(l10n),
    );
  }

  /// স্ক্রিনের মতোই ছবি: অনুপাতে ঘর, ভেতরে ক্ষেত্রফল, মাপ জানা থাকলে কাটার মাপ ও পিলারের দূরত্ব।
  static ReportDrawing _drawing(
    List<PartitionCell> cells,
    PartitionResult result,
    LandConverterService converter,
    PartitionSide side,
  ) {
    final l10n = appL10n;
    final weights = PartitionLayout.weights([
      for (final c in cells) c.squareFeet,
    ]);
    final fixed = result.widthFeet;
    final hasMarks =
        fixed != null &&
        cells.every((c) => c.startFeet != null && c.endFeet != null);

    return ReportDrawing(
      isHorizontal: side == PartitionSide.width,
      header: fixed == null
          ? null
          : l10n.partitionFixedValue(
              _fixedWord(side),
              PartitionText.number(fixed),
            ),
      cells: [
        for (var i = 0; i < cells.length; i++)
          ReportDrawingCell(
            title: cells[i].title,
            weight: weights[i],
            isRemaining: cells[i].isRemaining,
            lines: [
              PartitionText.value(
                cells[i].squareFeet,
                cells[i].focusUnit,
                converter,
              ),
              PartitionText.value(
                cells[i].squareFeet,
                PartitionText.partner(cells[i].focusUnit),
                converter,
              ),
            ],
            cutLabel: cells[i].cutFeet == null
                ? null
                : l10n.partitionFeet(PartitionText.number(cells[i].cutFeet!)),
          ),
      ],
      marks: hasMarks
          ? [
              PartitionText.number(cells.first.startFeet!),
              for (final c in cells) PartitionText.number(c.endFeet!),
            ]
          : const [],
      note: hasMarks ? l10n.partitionPillarNote : null,
    );
  }
}
