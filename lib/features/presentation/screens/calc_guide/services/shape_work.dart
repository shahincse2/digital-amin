import 'dart:math' as math;

import 'package:digital_amin/core/constants/land_unit_system.dart';
import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/core/utils/digit_style.dart';

import '../../calculator/models/land_shape.dart';
import '../../calculator/services/heron_area.dart';
import '../../converter/models/land_unit.dart';
import '../../converter/services/land_converter_service.dart';
import '../models/work_step.dart';
import 'work_format.dart';

/// খাতায় দেখানো যায় এমন আকৃতি (বহুভুজ ত্রিভুজে ভাগ হয়ে হিসাব হয়, তাই আলাদা নেই)।
const List<LandShape> guideShapes = [
  LandShape.rectangle,
  LandShape.square,
  LandShape.triangle,
  LandShape.trapezium,
  LandShape.circle,
];

/// আকৃতিটির কয়টি মাপ লাগে।
int guideShapeInputCount(LandShape shape) => switch (shape) {
  LandShape.rectangle => 2,
  LandShape.triangle || LandShape.trapezium => 3,
  LandShape.square || LandShape.circle || LandShape.polygon => 1,
};

/// আকৃতির ক্ষেত্রফলের খাতা। [inputs]-এর সব মান ফুটে।
/// ত্রিভুজ হওয়া অসম্ভব মাপ হলে `FormatException` (বার্তাসহ) ছোড়ে।
List<WorkStep> shapeWork({
  required LandShape shape,
  required List<double> inputs,
  required LandUnitSystem units,
}) {
  final l10n = appL10n;
  const n = WorkFormat.number;
  final sq = WorkFormat.sqft;
  final (formula, working, area) = _areaWork(shape, inputs);

  final converter = LandConverterService(units: units);
  const larger = [LandUnit.shotok, LandUnit.katha, LandUnit.bigha];

  return WorkFormat.numbered([
    WorkStep(title: l10n.guideShapeStep1, lines: [WorkLine(formula)]),
    WorkStep(
      title: l10n.guideShapeStep2,
      lines: [for (final line in working) WorkLine(line)],
    ),
    WorkStep(
      title: l10n.guideShapeStep3,
      lines: [
        for (final unit in larger)
          WorkLine(
            '${n(area)} ÷ ${n(converter.squareFeetPer(unit))} = '
            '${n(area / converter.squareFeetPer(unit))} ${unit.shortLabel}',
          ),
      ],
    ),
    WorkStep(
      title: l10n.guideAnswer,
      lines: [
        WorkLine(
          '${shape.label}: ${n(area)} $sq = '
          '${n(area / converter.squareFeetPer(LandUnit.shotok))} '
          '${LandUnit.shotok.shortLabel}',
          isResult: true,
        ),
      ],
    ),
  ]);
}

/// (সূত্রের লেখা, সংখ্যা বসানো লাইন, ক্ষেত্রফল বর্গফুটে)।
(String, List<String>, double) _areaWork(LandShape shape, List<double> inputs) {
  final l10n = appL10n;
  const n = WorkFormat.number;
  final sq = WorkFormat.sqft;

  switch (shape) {
    case LandShape.rectangle:
      final area = inputs[0] * inputs[1];
      return (
        l10n.guideFormulaRectangle,
        ['${n(inputs[0])} × ${n(inputs[1])} = ${n(area)} $sq'],
        area,
      );
    case LandShape.square:
      final area = inputs[0] * inputs[0];
      return (
        l10n.guideFormulaSquare,
        ['${n(inputs[0])} × ${n(inputs[0])} = ${n(area)} $sq'],
        area,
      );
    case LandShape.triangle:
      final (a, b, c) = (inputs[0], inputs[1], inputs[2]);
      final area = heronArea(a, b, c);
      final s = (a + b + c) / 2;
      final product = s * (s - a) * (s - b) * (s - c);
      return (
        l10n.guideFormulaTriangle,
        [
          's = (${n(a)} + ${n(b)} + ${n(c)}) ÷ 2 = ${n(s)}',
          's − a = ${n(s - a)},  s − b = ${n(s - b)},  s − c = ${n(s - c)}',
          '${n(s)} × ${n(s - a)} × ${n(s - b)} × ${n(s - c)} = ${n(product)}',
          '√${n(product)} = ${n(area)} $sq',
        ],
        area,
      );
    case LandShape.trapezium:
      final area = (inputs[0] + inputs[1]) * inputs[2] / 2;
      return (
        l10n.guideFormulaTrapezium,
        [
          '(${n(inputs[0])} + ${n(inputs[1])}) × ${n(inputs[2])} ÷ 2 = '
              '${n(area)} $sq',
        ],
        area,
      );
    case LandShape.circle:
      final area = math.pi * inputs[0] * inputs[0];
      final pi = math.pi.toStringAsFixed(8).localized;
      return (
        l10n.guideFormulaCircle,
        ['$pi × ${n(inputs[0])} × ${n(inputs[0])} = ${n(area)} $sq'],
        area,
      );
    case LandShape.polygon:
      throw ArgumentError('polygon has no single formula');
  }
}
