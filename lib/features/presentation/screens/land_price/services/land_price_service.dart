import 'package:digital_amin/core/constants/land_constants.dart';
import 'package:digital_amin/core/constants/land_unit_system.dart';

import '../../converter/models/land_unit.dart';
import '../../converter/services/land_converter_service.dart';
import '../models/land_price_result.dart';

/// এক এককের দাম থেকে অন্য এককের জমির মূল্য বের করে (মাঝখানে বর্গফুট)।
class LandPriceService {
  const LandPriceService({this.units = LandUnitSystem.standard});

  /// বিঘা ও কানির সংজ্ঞা (সেটিংস থেকে)।
  final LandUnitSystem units;

  /// [price] টাকা প্রতি [priceUnit] হলে [amount] [amountUnit] জমির মূল্য।
  LandPriceResult calculate({
    required double price,
    required LandUnit priceUnit,
    required double amount,
    required LandUnit amountUnit,
  }) {
    if (!_valid(price) || !_valid(amount)) {
      throw ArgumentError('price and amount must be finite and not negative');
    }

    final converter = LandConverterService(units: units);
    final pricePerSquareFoot = price / converter.squareFeetPer(priceUnit);
    final total =
        pricePerSquareFoot * amount * converter.squareFeetPer(amountUnit);
    final perShotok = pricePerSquareFoot * LandConstants.squareFeetPerShotok;

    if (!total.isFinite) throw ArgumentError('result is too large');
    final perKatha =
        pricePerSquareFoot * converter.squareFeetPer(LandUnit.katha);

    return LandPriceResult(
      total: total,
      perShotok: perShotok,
      perKatha: perKatha,
    );
  }

  bool _valid(double value) => value.isFinite && value >= 0;
}
