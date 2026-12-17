import 'package:digital_amin/core/l10n/app_l10n.dart';

enum LandShape {
  rectangle,
  square,
  triangle,
  trapezium,
  circle,
  polygon;

  /// বেছে নেওয়া ভাষায় আকৃতির নাম।
  String get label {
    final l10n = appL10n;
    return switch (this) {
      LandShape.rectangle => l10n.shapeRectangle,
      LandShape.square => l10n.shapeSquare,
      LandShape.triangle => l10n.shapeTriangle,
      LandShape.trapezium => l10n.shapeTrapezium,
      LandShape.circle => l10n.shapeCircle,
      LandShape.polygon => l10n.shapePolygon,
    };
  }
}
