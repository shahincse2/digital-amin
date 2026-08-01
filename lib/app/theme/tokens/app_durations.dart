import 'package:flutter/material.dart';

/// Centralized animation durations.
///
/// Never hardcode animation durations.
abstract final class AppDurations {
  AppDurations._();

  static const Duration extraFast = Duration(milliseconds: 100);

  static const Duration fast = Duration(milliseconds: 150);

  static const Duration normal = Duration(milliseconds: 250);

  static const Duration slow = Duration(milliseconds: 350);

  static const Duration extraSlow = Duration(milliseconds: 500);
}