import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';

/// ছোট ছবি: চতুর্ভুজের চার কোণ (ক খ গ ঘ) ও ক–গ কর্ণ, কোন বাহুর মাপ কোনটা বোঝাতে।
class PartitionQuadDiagram extends StatelessWidget {
  const PartitionQuadDiagram({super.key, this.diagonalBd = false});

  /// `true` হলে ড্যাশ রেখা খ–ঘ কর্ণে, নইলে ক–গ কর্ণে।
  final bool diagonalBd;

  static const _size = Size(190, 120);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;

    return Semantics(
      label: l10n.partitionQuadDiagramLabel,
      child: ExcludeSemantics(
        child: CustomPaint(
          size: _size,
          painter: _QuadPainter(
            letters: [
              l10n.partitionCornerA,
              l10n.partitionCornerB,
              l10n.partitionCornerC,
              l10n.partitionCornerD,
            ],
            line: scheme.onSurface,
            fill: scheme.primaryContainer,
            diagonal: scheme.primary,
            diagonalBd: diagonalBd,
            textScaler: MediaQuery.textScalerOf(context),
            textStyle: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: scheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}

class _QuadPainter extends CustomPainter {
  _QuadPainter({
    required this.letters,
    required this.line,
    required this.fill,
    required this.diagonal,
    required this.diagonalBd,
    required this.textScaler,
    required this.textStyle,
  });

  final List<String> letters;
  final Color line;
  final Color fill;
  final Color diagonal;
  final bool diagonalBd;
  final TextScaler textScaler;
  final TextStyle textStyle;

  @override
  void paint(Canvas canvas, Size size) {
    // ক উপরে-বামে, খ উপরে-ডানে, গ নিচে-ডানে, ঘ নিচে-বামে।
    final a = Offset(size.width * 0.14, size.height * 0.2);
    final b = Offset(size.width * 0.86, size.height * 0.12);
    final c = Offset(size.width * 0.8, size.height * 0.84);
    final d = Offset(size.width * 0.08, size.height * 0.78);
    final points = [a, b, c, d];

    final path = Path()..addPolygon(points, true);
    canvas
      ..drawPath(path, Paint()..color = fill)
      ..drawPath(
        path,
        Paint()
          ..color = line
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );

    final dash = Paint()
      ..color = diagonal
      ..strokeWidth = 2;
    final from = diagonalBd ? b : a;
    final to = diagonalBd ? d : c;
    final length = (to - from).distance;
    final unit = (to - from) / length;
    for (var at = 0.0; at < length; at += 12) {
      final end = at + 6 > length ? length : at + 6;
      canvas.drawLine(from + unit * at, from + unit * end, dash);
    }

    final pushes = [
      const Offset(-1, -1),
      const Offset(1, -1),
      const Offset(1, 1),
      const Offset(-1, 1),
    ];
    for (var i = 0; i < 4; i++) {
      final painter = TextPainter(
        text: TextSpan(text: letters[i], style: textStyle),
        textDirection: TextDirection.ltr,
        textScaler: textScaler,
      )..layout();
      final shift = Offset(
        pushes[i].dx * (painter.width / 2 + 3),
        pushes[i].dy * (painter.height / 2 + 1),
      );
      painter.paint(
        canvas,
        points[i] + shift - Offset(painter.width / 2, painter.height / 2),
      );
    }
  }

  @override
  bool shouldRepaint(_QuadPainter old) =>
      old.letters != letters ||
      old.line != line ||
      old.fill != fill ||
      old.diagonal != diagonal ||
      old.diagonalBd != diagonalBd ||
      old.textScaler != textScaler ||
      old.textStyle != textStyle;
}
