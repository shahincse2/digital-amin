import 'package:flutter/material.dart';

import 'package:digital_amin/app/theme/theme.dart';

/// Centralized application theme.
///
/// This is the only file that should be imported
/// from main.dart.
abstract final class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final colorScheme = AppColorScheme.light;

    return ThemeData(
      useMaterial3: true,

      brightness: Brightness.light,

      colorScheme: colorScheme,

      scaffoldBackgroundColor: colorScheme.surface,

      textTheme: AppTextTheme.light,

      appBarTheme: AppAppBarTheme.light,

      inputDecorationTheme: AppInputTheme.light,

      elevatedButtonTheme: AppButtonTheme.elevated,

      outlinedButtonTheme: AppButtonTheme.outlined,

      textButtonTheme: AppButtonTheme.text,

      cardTheme: AppCardTheme.light,

      dialogTheme: AppDialogTheme.light,

      snackBarTheme: AppSnackBarTheme.light,

      visualDensity: VisualDensity.adaptivePlatformDensity,

      splashFactory: InkRipple.splashFactory,
    );
  }
}