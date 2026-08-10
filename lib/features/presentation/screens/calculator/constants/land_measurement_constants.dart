class LandMeasurementConstants {
  LandMeasurementConstants._();

  // 1 হাত = 18 inch
  static const double inchPerHand = 18;

  // 1 foot = 12 inch
  static const double inchPerFoot = 12;

  // 1 হাত = 1.5 feet
  static const double feetPerHand =
      inchPerHand / inchPerFoot;

  // 4 হাত = 1 নল
  static const double handsPerNol = 4;

  // 1 নল = 6 feet
  static const double feetPerNol =
      handsPerNol * feetPerHand;

  // 1 Guniya = 10 feet
  static const double feetPerGuniya = 10;

  // 20 Nol × 20 Nol = 1 Bigha
  static const double nolPerBigha = 20;

  // 1 Bigha = 20 Katha
  static const double kathaPerBigha = 20;

  // 1 Bigha = 33 Shotok
  static const double shotokPerBigha = 33;

  // 20 × 6 = 120 feet
  // 120 × 120 = 14,400 sq ft
  static const double squareFeetPerBigha =
      (nolPerBigha * feetPerNol) *
          (nolPerBigha * feetPerNol);

  // 14,400 / 20 = 720 sq ft
  static const double squareFeetPerKatha =
      squareFeetPerBigha /
          kathaPerBigha;

  // 14,400 / 33 ≈ 436.36 sq ft
  static const double squareFeetPerShotok =
      squareFeetPerBigha /
          shotokPerBigha;
}