import 'package:flutter/material.dart';

import 'app_color_scheme.dart';
import 'tokens/app_border_radius.dart';
import 'tokens/app_insets.dart';
import 'tokens/app_text_styles.dart';

/// Centralized InputDecorationTheme.
///
/// Every TextField in the app should inherit this theme.
abstract final class AppInputTheme {
  AppInputTheme._();

  static InputDecorationTheme get light {
    final colors = AppColorScheme.light;

    OutlineInputBorder border(Color color) {
      return OutlineInputBorder(
        borderRadius: AppBorderRadius.lg,
        borderSide: BorderSide(
          color: color,
          width: 1,
        ),
      );
    }

    return InputDecorationTheme(
      filled: true,
      fillColor: colors.surface,

      contentPadding: AppInsets.input,

      hintStyle: AppTextStyles.bodyMedium.copyWith(
        color: colors.onSurfaceVariant,
      ),

      labelStyle: AppTextStyles.labelLarge.copyWith(
        color: colors.onSurfaceVariant,
      ),

      floatingLabelStyle: AppTextStyles.labelLarge.copyWith(
        color: colors.primary,
      ),

      errorStyle: AppTextStyles.bodySmall.copyWith(
        color: colors.error,
      ),

      enabledBorder: border(colors.outline),

      focusedBorder: border(colors.primary),

      errorBorder: border(colors.error),

      focusedErrorBorder: border(colors.error),

      disabledBorder: border(colors.outlineVariant),

      border: border(colors.outline),
    );
  }
}