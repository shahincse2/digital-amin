import 'package:digital_amin/core/constants/land_constants.dart';
import 'package:digital_amin/core/constants/land_unit_system.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ডিফল্ট (সরকারি সূত্র)', () {
    const units = LandUnitSystem.standard;

    test('বিঘা ও কাঠা', () {
      expect(units.squareFeetPerBigha, 14400);
      expect(units.squareFeetPerKatha, 720);
      expect(units.squareFeetPerChotak, 45);
    });

    test('কানি ও তার ভাগ', () {
      expect(units.squareFeetPerKani, 17280);
      expect(units.squareFeetPerGonda, 864);
      expect(units.squareFeetPerKora, 216);
      expect(units.squareFeetPerKranti, 72);
      expect(units.squareFeetPerTil, closeTo(3.6, 1e-9));
    });

    test('LandConstants-এর সাথে একই মান', () {
      expect(units.squareFeetPerGonda, LandConstants.squareFeetPerGonda);
      expect(units.squareFeetPerTil, LandConstants.squareFeetPerTil);
    });
  });

  group('শতকভিত্তিক বিকল্প', () {
    const units = LandUnitSystem(
      kani: KaniDefinition.byShotok,
      bigha: BighaDefinition.byShotok,
    );

    test('১ বিঘা = ৩৩ শতক', () {
      expect(units.squareFeetPerBigha, closeTo(14374.8, 1e-9));
      expect(units.squareFeetPerBigha / LandConstants.squareFeetPerShotok, 33);
    });

    test('কাঠা ও ছটাক বিঘার সাথে বদলায়', () {
      expect(units.squareFeetPerKatha, closeTo(718.74, 1e-9));
      expect(units.squareFeetPerChotak, closeTo(44.92125, 1e-9));
    });

    test('১ কানি = ৪০ শতক = ১৭,৪২৪', () {
      expect(units.squareFeetPerKani, closeTo(17424, 1e-9));
      expect(units.squareFeetPerGonda, closeTo(871.2, 1e-9));
    });
  });

  test('বিঘা ও কানি স্বাধীনভাবে বদলায়', () {
    final units = LandUnitSystem.standard.copyWith(
      kani: KaniDefinition.byShotok,
    );
    expect(units.squareFeetPerKani, closeTo(17424, 1e-9));
    expect(units.squareFeetPerBigha, 14400);
  });

  test('মান-সমতা', () {
    expect(const LandUnitSystem(), LandUnitSystem.standard);
    expect(
      const LandUnitSystem(bigha: BighaDefinition.byShotok) ==
          LandUnitSystem.standard,
      isFalse,
    );
  });
}
