import 'package:flutter/material.dart';

import 'app_color_scheme.dart';
import 'tokens/app_border_radius.dart';
import 'tokens/app_elevation.dart';
import 'tokens/app_insets.dart';
import 'tokens/app_text_styles.dart';

/// Centralized DialogTheme.
///
/// Every AlertDialog and Dialog should inherit this theme.
abstract final class AppDialogTheme {
  AppDialogTheme._();

  static DialogThemeData get light {
    final colors = AppColorScheme.light;

    return DialogThemeData(
      backgroundColor: colors.surface,

      surfaceTintColor: Colors.transparent,

      elevation: AppElevation.md,

      shape: const RoundedRectangleBorder(
        borderRadius: AppBorderRadius.xl,
      ),

      titleTextStyle: AppTextStyles.titleLarge.copyWith(
        color: colors.onSurface,
      ),

      contentTextStyle: AppTextStyles.bodyMedium.copyWith(
        color: colors.onSurfaceVariant,
      ),

      actionsPadding: AppInsets.button,
    );
  }
}