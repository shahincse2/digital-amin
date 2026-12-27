import 'package:digital_amin/core/constants/land_unit_system.dart';
import 'package:digital_amin/core/l10n/app_l10n.dart';

import '../../converter/models/land_unit.dart';
import '../../converter/services/land_converter_service.dart';
import '../models/work_step.dart';
import 'unit_work_note.dart';
import 'work_format.dart';

/// একক রূপান্তরের খাতা: আগে বর্গফুটে, তারপর চাওয়া এককে।
/// শেষ লাইনের মান `LandConverterService.convert`-এর ফলের সঙ্গে হুবহু মেলে।
List<WorkStep> convertWork({
  required double amount,
  required LandUnit from,
  required LandUnit to,
  required LandUnitSystem units,
}) {
  final l10n = appL10n;
  final converter = LandConverterService(units: units);
  final fromSqft = converter.squareFeetPer(from);
  final toSqft = converter.squareFeetPer(to);
  final totalSqft = amount * fromSqft;
  final answer = totalSqft / toSqft;

  const n = WorkFormat.number;
  final sq = WorkFormat.sqft;
  final one = n(1);

  final toSquareFeet = from == LandUnit.squareFeet
      ? [WorkLine(l10n.guideAlreadySqft)]
      : [
          for (final note in unitWorkNotes(from, units)) WorkLine(note),
          WorkLine('$one ${from.shortLabel} = ${n(fromSqft)} $sq'),
          WorkLine('${n(amount)} × ${n(fromSqft)} = ${n(totalSqft)} $sq'),
        ];

  return WorkFormat.numbered([
    WorkStep(title: l10n.guideConvStep1, lines: toSquareFeet),
    if (to != LandUnit.squareFeet)
      WorkStep(
        title: l10n.guideConvStep2(to.shortLabel),
        lines: [
          for (final note in unitWorkNotes(to, units)) WorkLine(note),
          WorkLine('$one ${to.shortLabel} = ${n(toSqft)} $sq'),
          WorkLine(
            '${n(totalSqft)} ÷ ${n(toSqft)} = ${n(answer)} ${to.shortLabel}',
          ),
        ],
      ),
    WorkStep(
      title: l10n.guideAnswer,
      lines: [
        WorkLine(
          '${n(amount)} ${from.shortLabel} = ${n(answer)} ${to.shortLabel}',
          isResult: true,
        ),
      ],
    ),
  ]);
}
