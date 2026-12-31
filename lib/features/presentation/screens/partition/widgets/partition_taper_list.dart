import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';

import '../../converter/services/land_converter_service.dart';
import '../models/partition_cell.dart';
import '../models/partition_shape.dart';
import '../models/quad_start.dart';
import '../services/partition_taper_text.dart';
import '../services/partition_text.dart';

/// ট্রাপিজিয়াম/ত্রিভুজে প্রতিটি ভাগের পরিমাণ এবং দুই বাহুতে কাটার মাপ ও পিলারের জায়গা।
class PartitionTaperList extends StatelessWidget {
  const PartitionTaperList({
    super.key,
    required this.cells,
    required this.shape,
    required this.converter,
    this.quadStart = QuadStart.ab,
    this.quadFlip = false,
  });

  final List<PartitionCell> cells;
  final PartitionShape shape;
  final LandConverterService converter;
  final QuadStart quadStart;
  final bool quadFlip;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final cell in cells)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: MergeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${cell.title}: '
                    '${PartitionText.value(cell.squareFeet, cell.focusUnit, converter)}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  for (final line in PartitionTaperText.lines(
                    l10n,
                    cell,
                    shape,
                    quadStart,
                    quadFlip,
                  ))
                    Text(line, style: const TextStyle(fontSize: 15)),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
