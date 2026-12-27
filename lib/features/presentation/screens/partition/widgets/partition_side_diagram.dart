import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';

import '../models/partition_side.dart';

/// ছোট ছবি: প্লটের কোন পাশ ঠিক থাকে আর কোন দিকে কেটে ভাগ হয়।
class PartitionSideDiagram extends StatelessWidget {
  const PartitionSideDiagram({super.key, required this.side});

  final PartitionSide side;

  static const double _long = 220;
  static const double _short = 100;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final color = Theme.of(context).colorScheme;
    final isWidth = side == PartitionSide.width;
    final fixedLabel = isWidth
        ? l10n.partitionSideWidth
        : l10n.partitionSideLength;
    final fixedWord = isWidth
        ? l10n.partitionWordWidth
        : l10n.partitionWordLength;
    final cutWord = isWidth
        ? l10n.partitionWordLength
        : l10n.partitionWordWidth;

    Widget cut(double a) => isWidth
        ? Positioned(
            left: a,
            top: 0,
            bottom: 0,
            child: VerticalDivider(
              width: 2,
              thickness: 2,
              color: color.primary,
            ),
          )
        : Positioned(
            top: a,
            left: 0,
            right: 0,
            child: Divider(height: 2, thickness: 2, color: color.primary),
          );

    final cuts = isWidth
        ? [_long / 3, _long * 2 / 3]
        : [_short / 3, _short * 2 / 3];

    return Semantics(
      label: l10n.partitionDiagramLabel(fixedWord, cutWord),
      child: ExcludeSemantics(
        child: Column(
          children: [
            Text(
              '$fixedLabel ✓',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: color.primary,
              ),
            ),
            const SizedBox(height: 4),
            SizedBox(
              width: _long,
              height: _short,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        border: Border.all(width: 2),
                        color: color.primaryContainer,
                      ),
                    ),
                  ),
                  for (final a in cuts) cut(a),
                ],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.partitionCutDirection(cutWord),
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
