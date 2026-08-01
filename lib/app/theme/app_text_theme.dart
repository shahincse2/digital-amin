import 'package:flutter/material.dart';

import 'app_color_scheme.dart';
import 'tokens/app_text_styles.dart';

/// Centralized TextTheme.
///
/// This maps our design tokens to Material 3 TextTheme.
abstract final class AppTextTheme {
  AppTextTheme._();

  static TextTheme get light {
    final colors = AppColorScheme.light;

    return TextTheme(
      displayLarge: AppTextStyles.displayLarge.copyWith(
        color: colors.onSurface,
      ),

      headlineLarge: AppTextStyles.headlineLarge.copyWith(
        color: colors.onSurface,
      ),

      headlineMedium: AppTextStyles.headlineMedium.copyWith(
        color: colors.onSurface,
      ),

      titleLarge: AppTextStyles.titleLarge.copyWith(
        color: colors.onSurface,
      ),

      titleMedium: AppTextStyles.titleMedium.copyWith(
        color: colors.onSurface,
      ),

      bodyLarge: AppTextStyles.bodyLarge.copyWith(
        color: colors.onSurface,
      ),

      bodyMedium: AppTextStyles.bodyMedium.copyWith(
        color: colors.onSurface,
      ),

      bodySmall: AppTextStyles.bodySmall.copyWith(
        color: colors.onSurfaceVariant,
      ),

      labelLarge: AppTextStyles.labelLarge.copyWith(
        color: colors.onSurface,
      ),

      labelMedium: AppTextStyles.labelMedium.copyWith(
        color: colors.onSurface,
      ),

      labelSmall: AppTextStyles.labelSmall.copyWith(
        color: colors.onSurfaceVariant,
      ),
    );
  }
}