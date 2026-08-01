/// Centralized spacing values.
///
/// Contains only spacing numbers.
/// Do not store EdgeInsets here.
abstract final class AppSpacing {
  AppSpacing._();

  // Base Grid (4pt)
  static const double xxs = 4.0;
  static const double xs = 8.0;
  static const double sm = 12.0;
  static const double md = 16.0;
  static const double lg = 20.0;
  static const double xl = 24.0;
  static const double xxl = 32.0;
  static const double xxxl = 40.0;
  static const double huge = 48.0;
  static const double massive = 64.0;

  // Component Heights
  static const double buttonHeight = 56.0;
  static const double textFieldHeight = 56.0;
  static const double appBarHeight = 64.0;

  // Icon Sizes
  static const double iconSm = 16.0;
  static const double iconMd = 20.0;
  static const double iconLg = 24.0;
  static const double iconXl = 32.0;

  //========================
// Section
//========================

  static const double sectionGap = 32;

//========================
// Grid
//========================

  static const double gridGap = 16;
}