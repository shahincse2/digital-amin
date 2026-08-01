import 'package:flutter/widgets.dart';

import 'app_radius.dart';

/// Centralized BorderRadius constants.
///
/// Never create BorderRadius.circular(...)
/// directly inside widgets.
abstract final class AppBorderRadius {
  AppBorderRadius._();

  static const BorderRadius none =
      BorderRadius.zero;

  static const BorderRadius xs =
  BorderRadius.all(
    Radius.circular(AppRadius.xs),
  );

  static const BorderRadius sm =
  BorderRadius.all(
    Radius.circular(AppRadius.sm),
  );

  static const BorderRadius md =
  BorderRadius.all(
    Radius.circular(AppRadius.md),
  );

  static const BorderRadius lg =
  BorderRadius.all(
    Radius.circular(AppRadius.lg),
  );

  static const BorderRadius xl =
  BorderRadius.all(
    Radius.circular(AppRadius.xl),
  );

  static const BorderRadius xxl =
  BorderRadius.all(
    Radius.circular(AppRadius.xxl),
  );

  static const BorderRadius pill =
  BorderRadius.all(
    Radius.circular(AppRadius.pill),
  );
}