import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';

import '../../converter/services/land_converter_service.dart';
import '../../land_price/widgets/land_price_card.dart';
import '../models/partition_focus.dart';
import '../models/partition_result.dart';
import '../models/partition_shape.dart';
import '../models/partition_side.dart';
import '../services/partition_cells.dart';
import '../services/partition_text.dart';
import 'partition_plot_drawing.dart';
import 'partition_quad_drawing.dart';
import 'partition_taper_drawing.dart';
import 'partition_taper_list.dart';

/// বাটোয়ারার ফল: প্রত্যেকের ভাগ, বাকি জমি ও মিলল কি না।
class PartitionResultCard extends StatelessWidget {
  const PartitionResultCard({
    super.key,
    required this.result,
    required this.converter,
    required this.side,
    this.focus = const PartitionFocus(),
  });

  final PartitionResult result;
  final LandConverterService converter;
  final PartitionSide side;

  /// ইউজারের বাছা এককগুলো; লেখায় এগুলো আগে আসে।
  final PartitionFocus focus;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    String amount(double sqft) =>
        PartitionText.amount(sqft, converter, focus: focus.total);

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

    final cells = PartitionCells.build(l10n, result, focus);

    return LandPriceCard(
      title: l10n.partitionResultTitle,
      children: [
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
        if (result.shape == PartitionShape.rectangle)
          PartitionPlotDrawing(
            cells: cells,
            converter: converter,
            side: side,
            fixedFeet: result.widthFeet,
          )
        else ...[
          if (result.quad != null)
            PartitionQuadDrawing(
              cells: cells,
              quad: result.quad!,
              start: result.quadStart,
              flip: result.quadFlip,
              diagonalIsBd: result.quadDiagonalIsBd,
              frameSideFeet: result.sideAFeet ?? result.quad!.ab,
            )
          else
            PartitionTaperDrawing(
              cells: cells,
              shape: result.shape,
              sideAFeet: result.sideAFeet,
              sideBFeet: result.sideBFeet ?? 0,
            ),
          const SizedBox(height: 16),
          PartitionTaperList(
            cells: cells,
            shape: result.shape,
            quadStart: result.quadStart,
            quadFlip: result.quadFlip,
            converter: converter,
          ),
        ],
        const SizedBox(height: 16),
        Text(l10n.partitionDisclaimer, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}
