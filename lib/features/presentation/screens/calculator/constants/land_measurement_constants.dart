class LandMeasurementConstants {
  const LandMeasurementConstants._();

  // =========================================
  // Guniya
  // =========================================

  /// ১ গুনিয়া = ১০ ফুট
  ///
  /// উদাহরণ:
  /// ৬.৮ গুনিয়া = ৬৮ ফুট
  /// ৩.২ গুনিয়া = ৩২ ফুট
  static const double feetPerGuniya = 10.0;

  // =========================================
  // Nol
  // =========================================

  /// ১ হাত = ১৮ ইঞ্চি = ১.৫ ফুট
  static const double feetPerHat = 1.5;

  /// ৪ হাত = ১ নল
  static const double hatPerNol = 4.0;

  /// ১ নল = ৬ ফুট
  static const double feetPerNol =
      hatPerNol * feetPerHat;

  // =========================================
  // Land Units
  // =========================================

  /// ২০ × ২০ নল = ১ বিঘা
  static const double squareFeetPerBigha =
      feetPerNol * 20 * feetPerNol * 20;

  /// ১ বিঘা = ২০ কাঠা
  static const double squareFeetPerKatha =
      squareFeetPerBigha / 20;

  /// ১ বিঘা = ৩৩ শতক
  static const double squareFeetPerShotok =
      squareFeetPerBigha / 33;
}