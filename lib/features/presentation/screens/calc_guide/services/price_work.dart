import 'package:digital_amin/core/constants/land_unit_system.dart';
import 'package:digital_amin/core/l10n/app_l10n.dart';

import '../../converter/models/land_unit.dart';
import '../../converter/services/land_converter_service.dart';
import '../../land_price/services/land_price_service.dart';
import '../models/work_step.dart';
import 'unit_work_note.dart';
import 'work_format.dart';

/// জমির মূল্যের খাতা: দাম প্রতি বর্গফুটে, জমি বর্গফুটে, তারপর গুণ।
/// মোট মূল্য `LandPriceService`-এর ফলের সঙ্গে হুবহু মেলে।
List<WorkStep> priceWork({
  required double price,
  required LandUnit priceUnit,
  required double amount,
  required LandUnit amountUnit,
  required LandUnitSystem units,
}) {
  final l10n = appL10n;
  final converter = LandConverterService(units: units);
  final result = LandPriceService(units: units).calculate(
    price: price,
    priceUnit: priceUnit,
    amount: amount,
    amountUnit: amountUnit,
  );

  final priceSqft = converter.squareFeetPer(priceUnit);
  final amountSqft = converter.squareFeetPer(amountUnit);
  final perSqft = price / priceSqft;
  final areaSqft = amount * amountSqft;

  const n = WorkFormat.number;
  const t = WorkFormat.taka;
  final sq = WorkFormat.sqft;
  final one = n(1);
  final taka = l10n.landPriceTaka('').trim();

  String perUnit(LandUnit unit, double value) =>
      '${n(perSqft)} × ${n(converter.squareFeetPer(unit))} = '
      '${t(value)} $taka / ${unit.shortLabel}';

  return WorkFormat.numbered([
    WorkStep(
      title: l10n.guidePriceStep1,
      lines: [
        for (final note in unitWorkNotes(priceUnit, units)) WorkLine(note),
        WorkLine('$one ${priceUnit.shortLabel} = ${n(priceSqft)} $sq'),
        WorkLine('${t(price)} ÷ ${n(priceSqft)} = ${n(perSqft)} $taka / $sq'),
      ],
    ),
    WorkStep(
      title: l10n.guidePriceStep2,
      lines: [
        for (final note in unitWorkNotes(amountUnit, units)) WorkLine(note),
        WorkLine('$one ${amountUnit.shortLabel} = ${n(amountSqft)} $sq'),
        WorkLine('${n(amount)} × ${n(amountSqft)} = ${n(areaSqft)} $sq'),
      ],
    ),
    WorkStep(
      title: l10n.guidePriceStep3,
      lines: [
        WorkLine(
          '${n(areaSqft)} × ${n(perSqft)} = ${t(result.total)} $taka',
          isResult: true,
        ),
      ],
    ),
    WorkStep(
      title: l10n.guidePriceStep4,
      lines: [
        WorkLine(perUnit(LandUnit.shotok, result.perShotok)),
        WorkLine(perUnit(LandUnit.katha, result.perKatha)),
      ],
    ),
  ], lastIsAnswer: false);
}
