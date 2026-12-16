/// জমি পরিমাপের সব মান একটি জায়গায়। অ্যাপের আর কোথাও ম্যাজিক নাম্বার নেই।
///
/// ভিত্তি একক: বর্গফুট। অন্য সব একক এখান থেকেই হিসাব হয়।
abstract final class LandConstants {
  // ---------- দৈর্ঘ্য ----------

  static const double inchesPerFoot = 12;

  /// ১ গুনিয়া = ১০ ফুট (ডিফল্ট; এলাকাভেদে ভিন্ন হতে পারে)।
  static const double feetPerGuniya = 10;

  /// ১ হাত = ১৮ ইঞ্চি = ১.৫ ফুট।
  static const double feetPerHat = 1.5;

  /// ১ নল = ৪ হাত।
  static const double hatPerNol = 4;

  /// ১ নল = ৬ ফুট।
  static const double feetPerNol = hatPerNol * feetPerHat;

  // ---------- ক্ষেত্রফল (বর্গফুটে) ----------

  /// ১ শতক = ৪৩৫.৬ বর্গফুট।
  static const double squareFeetPerShotok = 435.6;

  /// ১ একর = ৪৩,৫৬০ বর্গফুট।
  static const double squareFeetPerAcre = 43560;

  /// ১ বর্গমিটার ≈ ১০.৭৬৩৯ বর্গফুট।
  static const double squareFeetPerSquareMeter = 10.763910416709722;

  /// ১ হেক্টর = ১০,০০০ বর্গমিটার ≈ ১,০৭,৬৩৯.১ বর্গফুট।
  static const double squareFeetPerHectare = 10000 * squareFeetPerSquareMeter;

  /// ১ বর্গ নল (৪ হাতের নল) = ৬ ফুট × ৬ ফুট = ৩৬ বর্গফুট।
  static const double squareFeetPerSquareNol = feetPerNol * feetPerNol;

  /// ১ বর্গ নল (৮ হাতের নল) = ১২ ফুট × ১২ ফুট = ১৪৪ বর্গফুট (কানি-গণ্ডার হিসাবে)।
  static const double squareFeetPerSquareNol8Hat =
      (2 * feetPerNol) * (2 * feetPerNol);

  /// ১ বর্গ হাত = ১.৫ ফুট × ১.৫ ফুট = ২.২৫ বর্গফুট।
  static const double squareFeetPerSquareHat = feetPerHat * feetPerHat;

  /// ১ বর্গ গজ = ৩ ফুট × ৩ ফুট = ৯ বর্গফুট।
  static const double squareFeetPerSquareYard = 9;

  /// ১ বিঘা = ২০ × ২০ বর্গ নল = ১৪,৪০০ বর্গফুট।
  static const double squareFeetPerBigha = 400 * squareFeetPerSquareNol;

  /// বিকল্প সূত্র: ১ বিঘা = ৩৩ শতক = ১৪,৩৭৪.৮ বর্গফুট (শতকভিত্তিক হিসাব)।
  static const double squareFeetPerBighaByShotok = 33 * squareFeetPerShotok;

  /// ১ কাঠা = ১/২০ বিঘা = ৭২০ বর্গফুট।
  static const double squareFeetPerKatha = squareFeetPerBigha / 20;

  /// ১ ছটাক = ১/১৬ কাঠা = ৪৫ বর্গফুট।
  static const double squareFeetPerChotak = squareFeetPerKatha / 16;

  /// ১ কানি = ১২০ বর্গ নল (৮ হাতের নল) = ১৭,২৮০ বর্গফুট (সরকারি সূত্র)।
  static const double squareFeetPerKani = 120 * squareFeetPerSquareNol8Hat;

  /// বিকল্প সূত্র: ১ কানি = ৪০ শতক = ১৭,৪২৪ বর্গফুট (শতকভিত্তিক হিসাব)।
  static const double squareFeetPerKaniByShotok = 40 * squareFeetPerShotok;

  /// ১ কানি = ২০ গণ্ডা।
  static const double squareFeetPerGonda = squareFeetPerKani / 20;

  /// ১ গণ্ডা = ৪ কড়া।
  static const double squareFeetPerKora = squareFeetPerGonda / 4;

  /// ১ কড়া = ৩ ক্রান্তি।
  static const double squareFeetPerKranti = squareFeetPerKora / 3;

  /// ১ ক্রান্তি = ২০ তিল।
  static const double squareFeetPerTil = squareFeetPerKranti / 20;
}
