import 'package:digital_amin/core/constants/land_constants.dart';
import 'package:flutter_test/flutter_test.dart';

/// প্রতিটি মান docs/LAND_UNITS_REFERENCE.md-এর সঙ্গে মিলতে হবে।
void main() {
  group('সরকারি সূত্রের মান (বর্গফুটে)', () {
    test('শতক ও একর', () {
      expect(LandConstants.squareFeetPerShotok, 435.6);
      expect(LandConstants.squareFeetPerAcre, 43560);
      expect(
        LandConstants.squareFeetPerAcre / LandConstants.squareFeetPerShotok,
        closeTo(100, 1e-9),
      );
    });

    test('বিঘা, কাঠা, ছটাক', () {
      expect(LandConstants.squareFeetPerBigha, 14400);
      expect(LandConstants.squareFeetPerKatha, 720);
      expect(LandConstants.squareFeetPerChotak, 45);
    });

    test('কানি ও তার ধারা (৮ হাতের নল)', () {
      expect(LandConstants.squareFeetPerKani, 17280);
      expect(LandConstants.squareFeetPerGonda, 864);
      expect(LandConstants.squareFeetPerKora, 216);
      expect(LandConstants.squareFeetPerKranti, 72);
      expect(LandConstants.squareFeetPerTil, closeTo(3.6, 1e-9));
    });

    test('বিকল্প কানি (৪০ শতক) = ১৭,৪২৪', () {
      expect(LandConstants.squareFeetPerKaniByShotok, closeTo(17424, 1e-9));
    });

    test('হেক্টর ≈ ১,০৭,৬৩৯ বর্গফুট', () {
      expect(LandConstants.squareFeetPerHectare, closeTo(107639.1, 0.1));
    });
  });

  group('গণিতের সম্পর্ক', () {
    test('নল ও হাত', () {
      expect(LandConstants.feetPerNol, 6);
      expect(LandConstants.squareFeetPerSquareNol, 36);
      expect(LandConstants.squareFeetPerSquareNol8Hat, 144);
      expect(LandConstants.squareFeetPerSquareHat, 2.25);
      expect(LandConstants.squareFeetPerSquareYard, 9);
    });

    test('১ বিঘা = ৪০০ বর্গ নল = ৮০ হাত × ৮০ হাত', () {
      expect(
        LandConstants.squareFeetPerBigha,
        400 * LandConstants.squareFeetPerSquareNol,
      );
      expect(
        LandConstants.squareFeetPerBigha,
        80 * 80 * LandConstants.squareFeetPerSquareHat,
      );
    });

    test('১ কানি = ১২০ বর্গ নল (৮ হাত)', () {
      expect(
        LandConstants.squareFeetPerKani,
        120 * LandConstants.squareFeetPerSquareNol8Hat,
      );
    });

    test('১ বিঘা ≈ ৩৩ শতক (০.৫% সহনসীমা)', () {
      const shotok =
          LandConstants.squareFeetPerBigha / LandConstants.squareFeetPerShotok;
      expect(shotok, closeTo(33, 33 * 0.005));
    });
  });
}
