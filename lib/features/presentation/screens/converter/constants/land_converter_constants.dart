import '../../calculator/constants/land_measurement_constants.dart';

class LandConverterConstants {
  const LandConverterConstants._();

  // =========================================
  // Basic Area Units
  // =========================================

  static double get squareFeetPerShotok =>
      LandMeasurementConstants.squareFeetPerShotok;

  static double get squareFeetPerKatha =>
      LandMeasurementConstants.squareFeetPerKatha;

  static double get squareFeetPerBigha =>
      LandMeasurementConstants.squareFeetPerBigha;

  // =========================================
  // International Units
  // =========================================

  /// ১ একর = ৪৩,৫৬০ বর্গফুট
  static const double squareFeetPerAcre =
  43560.0;

  /// ১ হেক্টর = ১০,৭৬৩,৯১০.৪১৬৭ বর্গফুট
  static const double squareFeetPerHectare =
  10763910.4167097;

  // =========================================
  // Local Units
  // =========================================

  /// ১ কাঠা = ১৬ ছটাক
  static double get squareFeetPerChotak =>
      squareFeetPerKatha / 16;

  /// ১ কানি = ৪০ শতক
  static double get squareFeetPerKani =>
      squareFeetPerShotok * 40;

  /// ১ কানি = ২০ গণ্ডা
  static double get squareFeetPerGonda =>
      squareFeetPerKani / 20;

  /// ১ গণ্ডা = ৪ কড়া
  static double get squareFeetPerKora =>
      squareFeetPerGonda / 4;

  /// ১ কড়া = ৩ ক্রান্তি
  static double get squareFeetPerKranti =>
      squareFeetPerKora / 3;

  /// ১ ক্রান্তি = ২০ তিল
  static double get squareFeetPerTil =>
      squareFeetPerKranti / 20;

  /// ১ বর্গ নল = ১২ × ১২ = ১৪৪ বর্গফুট
  static const double squareFeetPerSquareNol =
  144.0;
}