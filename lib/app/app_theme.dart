import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  AppTheme._();
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryColor,
        brightness: Brightness.light,
        onError: Colors.white,
      ),
      inputDecorationTheme: _inputDecorationLightTheme,

      filledButtonTheme: _filledButtonLightTheme,
    );
  }

  // static FilledButtonThemeData get _filledButtonLightTheme {
  //   return FilledButtonThemeData(
  //     style: FilledButton.styleFrom(
  //       backgroundColor: AppColors.primaryColor,
  //       foregroundColor: Colors.white,
  //       shape: const StadiumBorder(),
  //     ),
  //   );
  // }

  static FilledButtonThemeData get _filledButtonLightTheme {
    return FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        shape: const StadiumBorder(),
        minimumSize: const Size(
          double.infinity,
          52,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 14,
        ),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        elevation: 0,
        disabledBackgroundColor:
        AppColors.primaryColor.withValues(
          alpha: 0.4,
        ),
        disabledForegroundColor:
        Colors.white70,
        overlayColor: Colors.white.withValues(
          alpha: 0.10,
        ),
      ),
    );
  }

  static InputDecorationTheme get _inputDecorationLightTheme {
    return InputDecorationTheme(
      hintStyle: TextStyle(
        fontSize: 12,
        color: Colors.grey.shade500,
      ),
      fillColor: Colors.white,
      filled: true,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.black26),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.black45),
      ),
    );
  }



  // ২. ডার্ক থিম কনফিগারেশন
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryColor,
        brightness: Brightness.dark,
        error: const Color(0xFFFFB4AB),
        onError: const Color(0xFF690005),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        errorStyle: TextStyle(fontSize: 14),
      ),
      filledButtonTheme: _filledButtonDarkTheme,
    );
  }

  static FilledButtonThemeData get _filledButtonDarkTheme {
    return FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        shape: const StadiumBorder(),
      ),
    );
  }
}