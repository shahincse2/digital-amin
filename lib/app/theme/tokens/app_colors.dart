import 'package:flutter/material.dart';

/// Centralized color palette for the entire application.
///
/// Never use Color(0xFF...) directly inside UI widgets.
/// Always use AppColors.
abstract final class AppColors {
  AppColors._();

  // ===========================
  // Brand Colors
  // ===========================

  static const Color primary = Color(0xFF0B8F6A);
  static const Color primaryDark = Color(0xFF087356);
  static const Color primaryLight = Color(0xFFE7F6F1);

  // ===========================
  // Background
  // ===========================

  static const Color background = Color(0xFFF7F8FA);
  static const Color surface = Colors.white;

  // ===========================
  // Text Colors
  // ===========================

  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textDisabled = Color(0xFF9CA3AF);

  // ===========================
  // Border & Divider
  // ===========================

  static const Color border = Color(0xFFD1D5DB);
  static const Color divider = Color(0xFFE5E7EB);

  // ===========================
  // Status Colors
  // ===========================

  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFDC2626);
  static const Color info = Color(0xFF2563EB);

  // ===========================
  // Utility Colors
  // ===========================

  static const Color transparent = Colors.transparent;
  static const Color white = Colors.white;
  static const Color black = Colors.black;
}