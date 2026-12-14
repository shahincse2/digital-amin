import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:flutter/material.dart';

extension LandShapeIcon on LandShape {
  /// আকৃতির চিহ্ন।
  IconData get icon {
    return switch (this) {
      LandShape.rectangle => Icons.rectangle_outlined,
      LandShape.square => Icons.crop_square,
      LandShape.triangle => Icons.change_history,
      LandShape.trapezium => Icons.filter_none,
      LandShape.circle => Icons.circle_outlined,
      LandShape.polygon => Icons.hexagon_outlined,
    };
  }
}
