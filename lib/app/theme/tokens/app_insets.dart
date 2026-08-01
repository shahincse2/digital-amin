import 'package:flutter/widgets.dart';

import 'app_spacing.dart';

/// Centralized EdgeInsets.
///
/// Never create EdgeInsets directly inside widgets.
/// Always use AppInsets.
abstract final class AppInsets {
  AppInsets._();

  // Screen
  static const EdgeInsets screen = EdgeInsets.symmetric(
    horizontal: AppSpacing.lg,
    vertical: AppSpacing.md,
  );

  // Card
  static const EdgeInsets card = EdgeInsets.all(
    AppSpacing.md,
  );

  // Dialog
  static const EdgeInsets dialog = EdgeInsets.all(
    AppSpacing.lg,
  );

  // List Tile
  static const EdgeInsets listItem = EdgeInsets.symmetric(
    horizontal: AppSpacing.md,
    vertical: AppSpacing.sm,
  );

  // TextField Content Padding
  static const EdgeInsets input = EdgeInsets.symmetric(
    horizontal: AppSpacing.md,
    vertical: AppSpacing.sm,
  );

  // Button
  static const EdgeInsets button = EdgeInsets.symmetric(
    horizontal: AppSpacing.lg,
    vertical: AppSpacing.sm,
  );

  // Horizontal
  static const EdgeInsets horizontalSM = EdgeInsets.symmetric(
    horizontal: AppSpacing.sm,
  );

  static const EdgeInsets horizontalMD = EdgeInsets.symmetric(
    horizontal: AppSpacing.md,
  );

  static const EdgeInsets horizontalLG = EdgeInsets.symmetric(
    horizontal: AppSpacing.lg,
  );

  // Vertical
  static const EdgeInsets verticalSM = EdgeInsets.symmetric(
    vertical: AppSpacing.sm,
  );

  static const EdgeInsets verticalMD = EdgeInsets.symmetric(
    vertical: AppSpacing.md,
  );

  static const EdgeInsets verticalLG = EdgeInsets.symmetric(
    vertical: AppSpacing.lg,
  );

  // Zero
  static const EdgeInsets zero = EdgeInsets.zero;
}