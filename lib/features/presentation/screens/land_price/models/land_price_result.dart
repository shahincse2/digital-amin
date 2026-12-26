/// জমির মূল্যের হিসাবের ফল (টাকায়)।
class LandPriceResult {
  const LandPriceResult({
    required this.total,
    required this.perShotok,
    required this.perKatha,
  });

  /// চাওয়া পরিমাণ জমির মোট মূল্য।
  final double total;

  /// তুলনার জন্য: প্রতি শতকের দাম।
  final double perShotok;

  /// তুলনার জন্য: প্রতি কাঠার দাম (সেটিংসের বিঘা অনুযায়ী)।
  final double perKatha;
}
