import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/partition_cell.dart';
import '../models/quad_start.dart';
import '../services/partition_cells.dart';
import '../services/partition_taper_text.dart';
import '../services/quad_geometry.dart';
import '../services/quad_sketch.dart';

/// চতুর্ভুজ জমির ছবি: আসল আকারে আঁকা, কোণে ক খ গ ঘ, ভেতরে ভাগের নম্বর।
/// চার বাহুর মাপ ছবির ওপরে লেখা থাকে; পিলারের জায়গা নিচের তালিকায় ([PartitionTaperList])।
class PartitionQuadDrawing extends StatelessWidget {
  const PartitionQuadDrawing({
    super.key,
    required this.cells,
    required this.quad,
    required this.start,
    required this.flip,
    required this.diagonalIsBd,
    required this.frameSideFeet,
  });

  final List<PartitionCell> cells;
  final QuadGeometry quad;

  /// ভাগ কোন বাহু থেকে শুরু।
  final QuadStart start;
  final bool flip;

  /// ভাগের হিসাবে ধরা প্রথম বাহুর দৈর্ঘ্য (ঘরের পিলারের দূরত্ব এর অনুপাতে)।
  final double frameSideFeet;

  /// ইউজার খ–ঘ কর্ণের মাপ দিলে `true`; ছবিতে সেই কর্ণ ড্যাশ রেখায় দেখায়।
  final bool diagonalIsBd;

  static const _maxHeight = 240.0;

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

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final border = Theme.of(context).colorScheme.onSurface;
    final letters = PartitionTaperText.quadCorners(l10n);
    final compass = PartitionTaperText.quadCompass(l10n);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final sketch = QuadSketch.of(
          geometry: quad,
          boundaries: PartitionCells.quadBoundaries(
            cells,
            frameSideFeet,
            reversed: start.reversedWith(flip: flip),
          ),
          rotated: start.isRotated,
          width: width,
          maxHeight: _maxHeight,
          padding: 40,
        );
        final spots = sketch.letterSpots(14);
        final sides = sketch.sideSpots(24);
        final colors = [
          for (var i = 0; i < cells.length; i++) _color(context, i, cells[i]),
        ];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final label in PartitionTaperText.quadSideLabels(l10n, quad))
              Text(
                label,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            Text(
              PartitionTaperText.quadNote(l10n, start, flip: flip),
              style: const TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: width,
              height: sketch.height,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  CustomPaint(
                    size: Size(width, sketch.height),
                    painter: _QuadPainter(
                      sketch,
                      colors,
                      border,
                      PartitionTaperText.quadDiagonalPair(isBd: diagonalIsBd),
                    ),
                  ),
                  for (var i = 0; i < 4; i++)
                    Positioned(
                      left: spots[i].$1 - 12,
                      top: spots[i].$2 - 12,
                      width: 24,
                      height: 24,
                      child: Center(
                        child: Text(
                          letters[i],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  for (var i = 0; i < 4; i++)
                    Positioned(
                      left: sides[i].$1 - 28,
                      top: sides[i].$2 - 12,
                      width: 56,
                      height: 24,
                      child: Center(
                        child: Text(
                          compass[i],
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  for (var i = 0; i < cells.length; i++) _cellTitle(sketch, i),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  /// টুকরো চওড়া হলে পুরো নাম, মাঝারি হলে সংখ্যা; সরু হলে নিচের তালিকাই ভরসা।
  Widget _cellTitle(QuadSketch sketch, int i) {
    final w = sketch.cellWidth(i);
    final cell = cells[i];
    final short = w < 56;
    if (w < 22 || (short && cell.isRemaining)) return const SizedBox.shrink();
    final center = sketch.center(i);
    return Positioned(
      left: center.$1 - (w - 4) / 2,
      width: w - 4,
      top: center.$2 - 12,
      child: Text(
        short ? '${i + 1}'.localized : cell.title,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _QuadPainter extends CustomPainter {
  const _QuadPainter(this.sketch, this.colors, this.border, this.diagonal);

  final QuadSketch sketch;
  final List<Color> colors;
  final Color border;

  /// ড্যাশ রেখা কোন দুই কোণের মধ্যে (কোণের সূচক)।
  final (int, int) diagonal;

  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 0; i < colors.length; i++) {
      final pts = sketch.cell(i);
      final path = Path()
        ..addPolygon([for (final p in pts) Offset(p.$1, p.$2)], true);
      canvas
        ..drawPath(path, Paint()..color = colors[i])
        ..drawPath(
          path,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2
            ..strokeJoin = StrokeJoin.round
            ..color = border,
        );
    }
    final corners = sketch.corners;
    final from = corners[diagonal.$1];
    final to = corners[diagonal.$2];
    final dx = to.$1 - from.$1;
    final dy = to.$2 - from.$2;
    final length = math.sqrt(dx * dx + dy * dy);
    final dash = Paint()
      ..color = border
      ..strokeWidth = 1.5;
    for (var at = 0.0; at < length; at += 10) {
      final end = at + 5 > length ? length : at + 5;
      canvas.drawLine(
        Offset(from.$1 + dx * at / length, from.$2 + dy * at / length),
        Offset(from.$1 + dx * end / length, from.$2 + dy * end / length),
        dash,
      );
    }
  }

  @override
  bool shouldRepaint(_QuadPainter old) =>
      old.border != border ||
      old.diagonal != diagonal ||
      old.sketch.geometry != sketch.geometry ||
      old.sketch.width != sketch.width ||
      old.sketch.boundaries.join(',') != sketch.boundaries.join(',') ||
      old.colors.join(',') != colors.join(',');
}
