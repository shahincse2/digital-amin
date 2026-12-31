import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/material.dart';

import '../models/partition_cell.dart';
import '../models/partition_shape.dart';
import '../services/partition_layout.dart';
import '../services/partition_taper_text.dart';
import '../services/partition_text.dart';
import '../services/taper_geometry.dart';

/// ট্রাপিজিয়াম/ত্রিভুজ আকারের প্লটের ছবি: উপরে ও নিচে বাহু, মাঝে ভাগের টুকরো,
/// প্রতিটি বাহুর সীমায় পিলারের দূরত্ব। বিস্তারিত লেখা নিচের তালিকায় ([PartitionTaperList])।
class PartitionTaperDrawing extends StatelessWidget {
  const PartitionTaperDrawing({
    super.key,
    required this.cells,
    required this.shape,
    required this.sideAFeet,
    required this.sideBFeet,
  });

  final List<PartitionCell> cells;
  final PartitionShape shape;

  /// ১ম বাহু (উপরে); ত্রিভুজে `null`।
  final double? sideAFeet;

  /// ২য় বাহু (নিচে) বা ত্রিভুজের ভূমি।
  final double sideBFeet;

  static const _stripHeight = 130.0;
  static const _padding = 34.0;
  static const _labelWidth = 64.0;

  /// পাশাপাশি দুটো সংখ্যার মধ্যে অন্তত এই দূরত্ব (লেখার আসল প্রস্থ + ফাঁক)।
  static const _markGap = 48.0;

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
    final a = sideAFeet;

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final geometry = TaperGeometry.of(
          topLength: a ?? 0,
          bottomLength: sideBFeet,
          weights: [for (final c in cells) c.taperWeight],
          width: width,
          padding: _padding,
        );
        final colors = [
          for (var i = 0; i < cells.length; i++) _color(context, i, cells[i]),
        ];
        final border = Theme.of(context).colorScheme.onSurface;
        // বড় ফন্টে সংখ্যা চওড়া হয়, তাই ফাঁকও সেই অনুপাতে বাড়ে।
        final gap = MediaQuery.textScalerOf(context).scale(_markGap);

        final topMarks = a == null || cells.first.startFeet == null
            ? const <String>[]
            : [
                PartitionText.number(cells.first.startFeet ?? 0),
                for (final c in cells) PartitionText.number(c.endFeet ?? 0),
              ];
        final bottomMarks = [
          PartitionText.number(cells.first.startBFeet ?? 0),
          for (final c in cells) PartitionText.number(c.endBFeet ?? 0),
        ];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (a != null)
              _sideLabel(
                PartitionTaperText.sideLabel(
                  l10n,
                  PartitionTaperText.firstName(l10n, shape),
                  a,
                ),
              ),
            _marks(
              topMarks,
              geometry.topXs,
              width,
              border,
              minGap: gap,
              onTop: true,
            ),
            SizedBox(
              width: width,
              height: _stripHeight,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  CustomPaint(
                    size: Size(width, _stripHeight),
                    painter: _TaperPainter(geometry, colors, border),
                  ),
                  for (var i = 0; i < cells.length; i++)
                    _cellTitle(context, cells[i], geometry, i),
                ],
              ),
            ),
            _marks(
              bottomMarks,
              geometry.bottomXs,
              width,
              border,
              minGap: gap,
              onTop: false,
            ),
            _sideLabel(
              PartitionTaperText.sideLabel(
                l10n,
                PartitionTaperText.secondName(l10n, shape),
                sideBFeet,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _sideLabel(String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Center(
      child: Text(
        value,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      ),
    ),
  );

  /// টুকরো চওড়া হলে পুরো নাম ("অংশ ২"), মাঝারি হলে শুধু সংখ্যা ("২"); সরু হলে নিচের তালিকাই ভরসা।
  Widget _cellTitle(
    BuildContext context,
    PartitionCell cell,
    TaperGeometry g,
    int i,
  ) {
    final w = g.cellWidth(i);
    final short = w < 56;
    if (w < 24 || (short && cell.isRemaining)) return const SizedBox.shrink();
    return Positioned(
      left: g.centerX(i) - (w - 4) / 2,
      width: w - 4,
      top: _stripHeight / 2 - 12,
      child: Text(
        short ? '${i + 1}'.localized : cell.title,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _marks(
    List<String> marks,
    List<double> xs,
    double width,
    Color border, {
    required double minGap,
    required bool onTop,
  }) {
    if (marks.isEmpty) return SizedBox(width: width);
    final rows = PartitionLayout.taperMarkRows(xs, minGap: minGap);
    final height = 40.0 + 24 * rows.fold<int>(0, (a, b) => a > b ? a : b);

    Widget mark(int i) {
      final left = (xs[i] - _labelWidth / 2).clamp(0.0, width - _labelWidth);
      final tick = Container(
        width: 2,
        height: 10.0 + 22 * rows[i],
        color: border,
      );
      final number = SizedBox(
        width: _labelWidth,
        child: Text(
          marks[i],
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      );
      final inner = SizedBox(
        width: _labelWidth,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: onTop ? [number, tick] : [tick, number],
        ),
      );
      return onTop
          ? Positioned(left: left, bottom: 0, child: inner)
          : Positioned(left: left, top: 0, child: inner);
    }

    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        clipBehavior: Clip.none,
        children: [for (var i = 0; i < xs.length; i++) mark(i)],
      ),
    );
  }
}

class _TaperPainter extends CustomPainter {
  const _TaperPainter(this.geometry, this.colors, this.border);

  final TaperGeometry geometry;
  final List<Color> colors;
  final Color border;

  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 0; i < colors.length; i++) {
      final path = Path()
        ..moveTo(geometry.topX(i), 0)
        ..lineTo(geometry.topX(i + 1), 0)
        ..lineTo(geometry.bottomX(i + 1), size.height)
        ..lineTo(geometry.bottomX(i), size.height)
        ..close();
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
  }

  @override
  bool shouldRepaint(_TaperPainter oldDelegate) =>
      oldDelegate.geometry != geometry ||
      oldDelegate.border != border ||
      !_sameColors(oldDelegate.colors, colors);

  static bool _sameColors(List<Color> a, List<Color> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}
