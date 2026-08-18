import 'package:flutter/material.dart';

import '../models/land_shape.dart';

class LandShapeIcon extends StatelessWidget {
  const LandShapeIcon({
    super.key,
    required this.shape,
    this.size = 20,
    this.color,
  });

  final LandShape shape;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final iconColor =
        color ?? Theme.of(context).iconTheme.color ?? Colors.black;

    return CustomPaint(
      size: Size.square(size),
      painter: _LandShapePainter(shape: shape, color: iconColor),
    );
  }
}

class _LandShapePainter extends CustomPainter {
  const _LandShapePainter({required this.shape, required this.color});

  final LandShape shape;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;

    switch (shape) {
      case LandShape.rectangle:
        canvas.drawRect(Rect.fromLTWH(w * .1, h * .25, w * .8, h * .5), paint);

      case LandShape.square:
        canvas.drawRect(Rect.fromLTWH(w * .2, h * .2, w * .6, h * .6), paint);

      case LandShape.triangle:
        final path = Path()
          ..moveTo(w * .5, h * .12)
          ..lineTo(w * .88, h * .82)
          ..lineTo(w * .12, h * .82)
          ..close();

        canvas.drawPath(path, paint);

      case LandShape.trapezium:
        final path = Path()
          ..moveTo(w * .28, h * .18)
          ..lineTo(w * .72, h * .18)
          ..lineTo(w * .9, h * .82)
          ..lineTo(w * .1, h * .82)
          ..close();

        canvas.drawPath(path, paint);

      case LandShape.circle:
        canvas.drawCircle(Offset(w / 2, h / 2), w * .34, paint);

      case LandShape.polygon:
        final path = Path()
          ..moveTo(w * .5, h * .1)
          ..lineTo(w * .85, h * .3)
          ..lineTo(w * .78, h * .78)
          ..lineTo(w * .35, h * .9)
          ..lineTo(w * .1, h * .5)
          ..close();

        canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _LandShapePainter oldDelegate) {
    return oldDelegate.shape != shape || oldDelegate.color != color;
  }
}
