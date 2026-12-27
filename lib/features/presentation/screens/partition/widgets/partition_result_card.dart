import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../../converter/services/land_converter_service.dart';
import '../../land_price/widgets/land_price_card.dart';
import '../models/partition_cell.dart';
import '../models/partition_result.dart';
import '../models/partition_side.dart';
import '../services/partition_text.dart';
import 'partition_plot_drawing.dart';

/// বাটোয়ারার ফল: প্রত্যেকের ভাগ, বাকি জমি ও মিলল কি না।
class PartitionResultCard extends StatelessWidget {
  const PartitionResultCard({
    super.key,
    required this.result,
    required this.converter,
    required this.side,
  });

  final PartitionResult result;
  final LandConverterService converter;
  final PartitionSide side;

  /// প্রতিটি ভাগ একটি ঘর; কিছু জমি বাকি থাকলে শেষে "বাকি" ঘর।
  List<PartitionCell> _cells(AppLocalizations l10n) {
    final fixed = result.widthFeet;
    final cells = <PartitionCell>[
      for (var i = 0; i < result.shares.length; i++)
        PartitionCell(
          title: l10n.partitionShareTitle('${i + 1}'.localized),
          squareFeet: result.shares[i].squareFeet,
          cutFeet: result.shares[i].lengthFeet,
          startFeet: result.shares[i].startFeet,
          endFeet: result.shares[i].endFeet,
        ),
    ];
    final rest = result.remainingSquareFeet;
    if (!result.isBalanced && !result.isOver) {
      final cut = fixed == null ? null : rest / fixed;
      final start = cells.isEmpty ? null : cells.last.endFeet;
      cells.add(
        PartitionCell(
          title: l10n.partitionRemainingTitle,
          squareFeet: rest,
          cutFeet: cut,
          startFeet: start,
          endFeet: start == null || cut == null ? null : start + cut,
          isRemaining: true,
        ),
      );
    }
    return cells;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    String amount(double sqft) => PartitionText.amount(sqft, converter);

    final status = result.isBalanced
        ? (l10n.partitionBalanced, Icons.check_circle_outline)
        : result.isOver
        ? (
            l10n.partitionOver(amount(-result.remainingSquareFeet)),
            Icons.warning_amber_rounded,
          )
        : (
            l10n.partitionRemaining(amount(result.remainingSquareFeet)),
            Icons.info_outline,
          );

    return LandPriceCard(
      title: l10n.partitionResultTitle,
      children: [
        Text(
          l10n.partitionSummaryTotal(amount(result.totalSquareFeet)),
          style: const TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.partitionSummaryGiven(amount(result.usedSquareFeet)),
          style: const TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExcludeSemantics(child: Icon(status.$2)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                status.$1,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const Divider(height: 28),
        PartitionPlotDrawing(
          cells: _cells(l10n),
          converter: converter,
          side: side,
          fixedFeet: result.widthFeet,
        ),
        const SizedBox(height: 16),
        Text(l10n.partitionDisclaimer, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}
