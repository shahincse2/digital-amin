import 'package:flutter/material.dart';

import 'app_color_scheme.dart';
import 'tokens/app_border_radius.dart';
import 'tokens/app_insets.dart';
import 'tokens/app_text_styles.dart';

/// Centralized SnackBarTheme.
///
/// Every SnackBar in the application should inherit this theme.
abstract final class AppSnackBarTheme {
  AppSnackBarTheme._();

  static SnackBarThemeData get light {
    final colors = AppColorScheme.light;

    return SnackBarThemeData(
      behavior: SnackBarBehavior.floating,

      backgroundColor: colors.inverseSurface,

      contentTextStyle: AppTextStyles.bodyMedium.copyWith(
        color: colors.onInverseSurface,
      ),

      actionTextColor: colors.primary,

      shape: const RoundedRectangleBorder(
        borderRadius: AppBorderRadius.lg,
      ),

      insetPadding: AppInsets.screen,

      elevation: 0,

      showCloseIcon: true,

      closeIconColor: colors.onInverseSurface,
    );
  }
}