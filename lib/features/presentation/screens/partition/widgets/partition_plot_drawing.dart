import 'dart:math' as math;

import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';

import '../../converter/services/land_converter_service.dart';
import '../models/partition_cell.dart';
import '../models/partition_side.dart';
import '../services/partition_layout.dart';
import '../services/partition_text.dart';
import 'partition_cell_box.dart';

/// প্লটের ছবি: প্রতিটি ভাগ একটি ঘর, ভেতরে ক্ষেত্রফল; মাপ ও পিলারের দূরত্ব ঘরের সঙ্গে লেখা।
class PartitionPlotDrawing extends StatelessWidget {
  const PartitionPlotDrawing({
    super.key,
    required this.cells,
    required this.converter,
    required this.side,
    this.fixedFeet,
  });

  final List<PartitionCell> cells;
  final LandConverterService converter;
  final PartitionSide side;

  /// ঠিক-রাখা পাশের মাপ (ফুট); না দিলে শুধু ঘর ও ক্ষেত্রফল দেখায়।
  final double? fixedFeet;

  Color _color(BuildContext context, int i, PartitionCell cell) {
    final scheme = Theme.of(context).colorScheme;
    if (cell.isRemaining) return scheme.surfaceContainerHighest;
    final palette = [
      scheme.primaryContainer,
      scheme.secondaryContainer,
      scheme.tertiaryContainer,
    ];
    return palette[i % palette.length];
  }

  String _feet(BuildContext context, double? value) =>
      context.l10n.partitionFeet(PartitionText.number(value ?? 0));

  @override
  Widget build(BuildContext context) {
    final weights = PartitionLayout.weights([
      for (final c in cells) c.squareFeet,
    ]);
    final hasCut = fixedFeet != null;
    final l10n = context.l10n;
    final sideWord = side == PartitionSide.width
        ? l10n.partitionWordWidth
        : l10n.partitionWordLength;

    final header = hasCut
        ? Text(
            l10n.partitionFixedValue(
              sideWord,
              PartitionText.number(fixedFeet ?? 0),
            ),
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          )
        : const SizedBox.shrink();

    final body = side == PartitionSide.width
        ? _horizontal(context, weights, hasCut)
        : _vertical(context, weights, hasCut);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        header,
        if (hasCut) const SizedBox(height: 8),
        body,
        if (hasCut) ...[
          const SizedBox(height: 8),
          Text(l10n.partitionPillarNote, style: const TextStyle(fontSize: 14)),
        ],
      ],
    );
  }

  /// পিলারের জায়গা: প্রথম ঘরের শুরু, তারপর প্রতিটি ঘরের শেষ।
  List<double> _marks() => [
    cells.first.startFeet ?? 0,
    for (final c in cells) c.endFeet ?? 0,
  ];

  Widget _markLabel(BuildContext context, double value) => Text(
    PartitionText.number(value),
    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
  );

  Widget _horizontal(BuildContext context, List<double> weights, bool hasCut) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final total = math.max(constraints.maxWidth - 24, 96.0 * cells.length);
        final marks = _marks();
        var x = 0.0;
        final xs = [0.0];
        for (final w in weights) {
          x += total * w;
          xs.add(x);
        }

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: SizedBox(
              width: total,
              child: Column(
                children: [
                  if (hasCut)
                    Row(
                      children: [
                        for (var i = 0; i < cells.length; i++)
                          SizedBox(
                            width: total * weights[i],
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Text(
                                _feet(context, cells[i].cutFeet),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var i = 0; i < cells.length; i++)
                          SizedBox(
                            width: total * weights[i],
                            child: PartitionCellBox(
                              cell: cells[i],
                              color: _color(context, i, cells[i]),
                              converter: converter,
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (hasCut)
                    SizedBox(
                      height: 40,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          for (var i = 0; i < xs.length; i++)
                            Positioned(
                              left: xs[i] - 30,
                              width: 60,
                              top: 0,
                              child: Column(
                                children: [
                                  Container(
                                    width: 2,
                                    height: 10,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                  ),
                                  _markLabel(context, marks[i]),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _vertical(BuildContext context, List<double> weights, bool hasCut) {
    final marks = _marks();

    Widget tick(double value) => Transform.translate(
      offset: const Offset(0, -10),
      child: Row(
        children: [
          Container(
            width: 14,
            height: 2,
            color: Theme.of(context).colorScheme.onSurface,
          ),
          const SizedBox(width: 4),
          _markLabel(context, value),
        ],
      ),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        children: [
          for (var i = 0; i < cells.length; i++)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: PartitionCellBox(
                      cell: cells[i],
                      color: _color(context, i, cells[i]),
                      converter: converter,
                      minHeight: 70 + 260 * weights[i],
                    ),
                  ),
                  if (hasCut)
                    SizedBox(
                      width: 100,
                      child: Padding(
                        padding: const EdgeInsetsDirectional.only(start: 4),
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Positioned(top: 0, left: 0, child: tick(marks[i])),
                            Center(
                              child: Text(
                                _feet(context, cells[i].cutFeet),
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            if (i == cells.length - 1)
                              Positioned(
                                bottom: 0,
                                left: 0,
                                child: Transform.translate(
                                  offset: const Offset(0, 10),
                                  child: tick(marks[i + 1]),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
