import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_fonts.dart';

/// অ্যাপের থিম। শুধু হালকা থিম আছে (কৃষকদের জন্য সবসময় পরিষ্কার সাদা-সবুজ)।
abstract final class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      // অ্যাপের সাথেই আসা বাংলা ফন্ট; পুরনো ফোনেও লেখা একই রকম ও পরিষ্কার দেখায়।
      fontFamily: AppFonts.family,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryColor,
        onError: AppColors.whiteColor,
      ),
      inputDecorationTheme: _inputDecorationTheme,
      filledButtonTheme: _filledButtonTheme,
      snackBarTheme: _snackBarTheme,
    );
  }

  /// অ্যাপের সবুজ রঙের স্ন্যাকবার; সাদা লেখা, হলুদ বাটন।
  static SnackBarThemeData get _snackBarTheme {
    return SnackBarThemeData(
      backgroundColor: AppColors.primaryColor,
      contentTextStyle: const TextStyle(
        fontSize: 16,
        height: 1.4,
        color: AppColors.whiteColor,
      ),
      actionTextColor: AppColors.snackBarAction,
      disabledActionTextColor: AppColors.onPrimaryMuted,
      behavior: SnackBarBehavior.floating,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  static FilledButtonThemeData get _filledButtonTheme {
    return FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: AppColors.whiteColor,
        shape: const StadiumBorder(),
        minimumSize: const Size(double.infinity, 52),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        elevation: 0,
        disabledBackgroundColor: AppColors.primaryColor.withValues(alpha: 0.4),
        disabledForegroundColor: AppColors.onPrimaryMuted,
        overlayColor: AppColors.whiteColor.withValues(alpha: 0.10),
      ),
    );
  }

  static InputDecorationTheme get _inputDecorationTheme {
    return InputDecorationTheme(
      hintStyle: const TextStyle(fontSize: 15, color: AppColors.textHint),
      fillColor: AppColors.whiteColor,
      filled: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.borderStrong),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.borderStrong),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.5),
      ),
    );
  }
}
