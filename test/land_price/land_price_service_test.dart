import 'package:digital_amin/features/presentation/screens/converter/models/land_unit.dart';
import 'package:digital_amin/features/presentation/screens/land_price/services/land_price_service.dart';
import 'package:flutter_test/flutter_test.dart';

const _service = LandPriceService();

double _total(double price, LandUnit priceUnit, double amount, LandUnit unit) {
  return _service
      .calculate(
        price: price,
        priceUnit: priceUnit,
        amount: amount,
        amountUnit: unit,
      )
      .total;
}

void main() {
  group('জমির মূল্য', () {
    test('একই এককে: ৫,০০,০০০ প্রতি শতকে ১ শতক = ৫,০০,০০০', () {
      expect(
        _total(500000, LandUnit.shotok, 1, LandUnit.shotok),
        closeTo(500000, 1e-6),
      );
    });

    test('১ একর = ১০০ শতক, তাই দাম ১০০ গুণ', () {
      expect(
        _total(500000, LandUnit.shotok, 1, LandUnit.acre),
        closeTo(50000000, 1e-3),
      );
    });

    test('বিঘার দামে কাঠার মূল্য: ১ বিঘা = ২০ কাঠা', () {
      expect(
        _total(1440000, LandUnit.bigha, 1, LandUnit.katha),
        closeTo(72000, 1e-6),
      );
    });

    test('বর্গফুটের দামে বর্গফুটের মূল্য', () {
      expect(
        _total(100, LandUnit.squareFeet, 10, LandUnit.squareFeet),
        closeTo(1000, 1e-9),
      );
    });

    test('শতকে দাম ৫,০০,০০০, ১০ কাঠা জমি', () {
      // ১০ কাঠা = ৭২০০ বর্গফুট; ১ শতক = ৪৩৫.৬ বর্গফুট
      expect(
        _total(500000, LandUnit.shotok, 10, LandUnit.katha),
        closeTo(500000 / 435.6 * 7200, 1e-3),
      );
    });

    test('প্রতি শতকের দাম তুলনার জন্য আসে', () {
      final result = _service.calculate(
        price: 1440000,
        priceUnit: LandUnit.bigha,
        amount: 1,
        amountUnit: LandUnit.katha,
      );
      // ১ বিঘা = ১৪৪০০ বর্গফুট → বর্গফুট ১০০ টাকা → শতক ৪৩,৫৬০
      expect(result.perShotok, closeTo(43560, 1e-6));
    });

    test('জমি ০ হলে মূল্য ০', () {
      expect(_total(500000, LandUnit.shotok, 0, LandUnit.katha), 0);
    });

    test('ঋণাত্মক বা অসীম মান নিলে ভুল দেখায়', () {
      expect(
        () => _total(-1, LandUnit.shotok, 1, LandUnit.shotok),
        throwsArgumentError,
      );
      expect(
        () => _total(1, LandUnit.shotok, -1, LandUnit.shotok),
        throwsArgumentError,
      );
      expect(
        () => _total(double.infinity, LandUnit.shotok, 1, LandUnit.shotok),
        throwsArgumentError,
      );
    });
  });
}
