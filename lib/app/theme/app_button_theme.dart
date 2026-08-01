import 'package:flutter/material.dart';

import 'app_color_scheme.dart';
import 'tokens/app_border_radius.dart';
import 'tokens/app_elevation.dart';
import 'tokens/app_insets.dart';
import 'tokens/app_spacing.dart';
import 'tokens/app_text_styles.dart';

/// Centralized button themes.
///
/// All buttons in the app should use these themes.
abstract final class AppButtonTheme {
  AppButtonTheme._();

  static ElevatedButtonThemeData get elevated {
    final colors = AppColorScheme.light;

    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: AppElevation.none,
        minimumSize: const Size(
          double.infinity,
          AppSpacing.buttonHeight,
        ),
        padding: AppInsets.button,
        shape: const RoundedRectangleBorder(
          borderRadius: AppBorderRadius.lg,
        ),
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
        textStyle: AppTextStyles.labelLarge,
      ),
    );
  }

  static OutlinedButtonThemeData get outlined {
    final colors = AppColorScheme.light;

    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(
          double.infinity,
          AppSpacing.buttonHeight,
        ),
        padding: AppInsets.button,
        side: BorderSide(
          color: colors.outline,
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: AppBorderRadius.lg,
        ),
        foregroundColor: colors.primary,
        textStyle: AppTextStyles.labelLarge,
      ),
    );
  }

  static TextButtonThemeData get text {
    final colors = AppColorScheme.light;

    return TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: const Size(
          0,
          AppSpacing.buttonHeight,
        ),
        padding: AppInsets.button,
        foregroundColor: colors.primary,
        textStyle: AppTextStyles.labelLarge,
      ),
    );
  }
}