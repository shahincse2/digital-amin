import 'package:flutter/material.dart';

import 'app_color_scheme.dart';
import 'tokens/app_border_radius.dart';
import 'tokens/app_elevation.dart';
import 'tokens/app_insets.dart';

/// Centralized CardTheme.
///
/// All cards in the app should inherit this theme.
abstract final class AppCardTheme {
  AppCardTheme._();

  static CardThemeData get light {
    final colors = AppColorScheme.light;

    return CardThemeData(
      elevation: AppElevation.sm,

      color: colors.surface,

      shadowColor: colors.shadow,

      margin: AppInsets.zero,

      shape: const RoundedRectangleBorder(
        borderRadius: AppBorderRadius.lg,
      ),

      clipBehavior: Clip.antiAlias,
    );
  }
}