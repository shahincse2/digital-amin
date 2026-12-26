import '../../converter/models/land_unit.dart';

/// ইতিহাসে সেভ করা একটি মূল্যের হিসাব।
class LandPriceRecord {
  const LandPriceRecord({
    required this.id,
    required this.createdAt,
    required this.price,
    required this.priceUnit,
    required this.amount,
    required this.amountUnit,
    required this.total,
  });

  final String id;
  final DateTime createdAt;

  /// ইউজারের দেওয়া দাম (টাকা), যা [priceUnit] এককের।
  final double price;
  final LandUnit priceUnit;

  /// যতটুকু জমির মূল্য জানতে চাওয়া হয়েছে।
  final double amount;
  final LandUnit amountUnit;

  /// সেভ করার সময়ের মোট মূল্য (টাকা)।
  final double total;
}
