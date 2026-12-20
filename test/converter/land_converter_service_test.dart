import 'package:digital_amin/features/presentation/screens/converter/models/land_unit.dart';
import 'package:digital_amin/features/presentation/screens/converter/services/land_converter_service.dart';
import 'package:flutter_test/flutter_test.dart';

const _service = LandConverterService();

double _convert(double value, LandUnit from, LandUnit to) {
  return _service
      .convert(value: value, fromUnit: from)
      .firstWhere((result) => result.unit == to)
      .value;
}

void main() {
  group('সরকারি সূত্র', () {
    test('১ বিঘা', () {
      expect(_convert(1, LandUnit.bigha, LandUnit.katha), closeTo(20, 1e-9));
      expect(_convert(1, LandUnit.bigha, LandUnit.chotak), closeTo(320, 1e-9));
      expect(_convert(1, LandUnit.bigha, LandUnit.squareFeet), 14400);
      expect(
        _convert(1, LandUnit.bigha, LandUnit.squareHat),
        closeTo(6400, 1e-9),
      );
      expect(
        _convert(1, LandUnit.bigha, LandUnit.squareYard),
        closeTo(1600, 1e-9),
      );
      expect(
        _convert(1, LandUnit.bigha, LandUnit.shotok),
        closeTo(33.06, 0.01),
      );
    });

    test('১ কানি = ২০ গণ্ডা = ৮০ কড়া = ১৭,২৮০ বর্গফুট', () {
      expect(_convert(1, LandUnit.kani, LandUnit.gonda), closeTo(20, 1e-9));
      expect(_convert(1, LandUnit.kani, LandUnit.kora), closeTo(80, 1e-9));
      expect(_convert(1, LandUnit.kani, LandUnit.kranti), closeTo(240, 1e-9));
      expect(_convert(1, LandUnit.kani, LandUnit.til), closeTo(4800, 1e-9));
      expect(_convert(1, LandUnit.kani, LandUnit.squareFeet), 17280);
      expect(
        _convert(1, LandUnit.kani, LandUnit.squareNolEightHat),
        closeTo(120, 1e-9),
      );
    });

    test('১ একর = ১০০ শতক = ৪৩,৫৬০ বর্গফুট', () {
      expect(_convert(1, LandUnit.acre, LandUnit.shotok), closeTo(100, 1e-9));
      expect(_convert(1, LandUnit.acre, LandUnit.squareFeet), 43560);
      expect(
        _convert(1, LandUnit.acre, LandUnit.squareMeter),
        closeTo(4047, 1),
      );
    });

    test('১ হেক্টর ≈ ১০,০০০ বর্গমিটার ≈ ২.৪৭ একর', () {
      expect(
        _convert(1, LandUnit.hectare, LandUnit.squareMeter),
        closeTo(10000, 0.01),
      );
      expect(
        _convert(1, LandUnit.hectare, LandUnit.squareFeet),
        closeTo(107639, 1),
      );
      expect(
        _convert(1, LandUnit.hectare, LandUnit.acre),
        closeTo(2.471, 0.001),
      );
      expect(
        _convert(1, LandUnit.hectare, LandUnit.bigha),
        closeTo(7.475, 0.001),
      );
    });

    test('বর্গ নল: ৪ হাত = ৩৬, ৮ হাত = ১৪৪', () {
      expect(_convert(1, LandUnit.squareNol, LandUnit.squareFeet), 36);
      expect(_convert(1, LandUnit.squareNolEightHat, LandUnit.squareFeet), 144);
      expect(
        _convert(400, LandUnit.squareNol, LandUnit.bigha),
        closeTo(1, 1e-9),
      );
    });
  });

  group('সাধারণ আচরণ', () {
    test('শূন্য থেকে সব শূন্য', () {
      final results = _service.convert(value: 0, fromUnit: LandUnit.shotok);
      expect(results.every((result) => result.value == 0), isTrue);
    });

    test('ফলাফলে সব একক একবার করে আছে', () {
      final results = _service.convert(value: 5, fromUnit: LandUnit.katha);
      expect(results.map((result) => result.unit), LandUnit.values);
    });

    test('রাউন্ড-ট্রিপ: যেকোনো একক থেকে ঘুরে এসে একই মান', () {
      for (final from in LandUnit.values) {
        for (final to in LandUnit.values) {
          final there = _convert(7.5, from, to);
          final back = _convert(there, to, from);
          expect(back, closeTo(7.5, 7.5 * 1e-9), reason: '$from → $to → $from');
        }
      }
    });

    test('ঋণাত্মক, NaN বা অসীম মানে ArgumentError', () {
      for (final bad in [-1.0, double.nan, double.infinity]) {
        expect(
          () => _service.convert(value: bad, fromUnit: LandUnit.shotok),
          throwsArgumentError,
        );
      }
    });
  });
}
