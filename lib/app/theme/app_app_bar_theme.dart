import 'package:flutter/material.dart';

import 'app_color_scheme.dart';
import 'tokens/app_elevation.dart';
import 'tokens/app_text_styles.dart';

/// Centralized AppBarTheme.
///
/// Every AppBar in the application should inherit this theme.
abstract final class AppAppBarTheme {
  AppAppBarTheme._();

  static AppBarTheme get light {
    final colors = AppColorScheme.light;

    return AppBarTheme(
      centerTitle: false,

      elevation: AppElevation.none,

      scrolledUnderElevation: AppElevation.none,

      backgroundColor: colors.surface,

      foregroundColor: colors.onSurface,

      surfaceTintColor: Colors.transparent,

      shadowColor: Colors.transparent,

      iconTheme: IconThemeData(
        color: colors.onSurface,
        size: 24,
      ),

      actionsIconTheme: IconThemeData(
        color: colors.onSurface,
        size: 24,
      ),

      titleTextStyle: AppTextStyles.titleLarge.copyWith(
        color: colors.onSurface,
      ),
    );
  }
}