import 'package:flutter/material.dart';

import 'tokens/app_colors.dart';

/// Centralized Material 3 Color Scheme.
///
/// This is the single source of truth for all theme colors.
abstract final class AppColorScheme {
  AppColorScheme._();

  static const ColorScheme light = ColorScheme(
    brightness: Brightness.light,

    primary: AppColors.primary,
    onPrimary: AppColors.white,

    secondary: AppColors.primary,
    onSecondary: AppColors.white,

    tertiary: AppColors.info,
    onTertiary: AppColors.white,

    error: AppColors.error,
    onError: AppColors.white,

    surface: AppColors.surface,
    onSurface: AppColors.textPrimary,

    surfaceContainerHighest: AppColors.background,

    outline: AppColors.border,
    outlineVariant: AppColors.divider,

    shadow: Colors.black26,
    scrim: Colors.black54,

    inverseSurface: AppColors.textPrimary,
    onInverseSurface: AppColors.white,
    inversePrimary: AppColors.primaryLight,

    surfaceContainerLow: AppColors.surface,

    surfaceContainer: AppColors.background,

    onSurfaceVariant: AppColors.textSecondary,
  );
}