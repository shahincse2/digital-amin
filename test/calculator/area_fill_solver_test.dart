import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/services/area_fill_solver.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AreaFillSolver', () {
    test('আয়তক্ষেত্র: ৫ শতক, দৈর্ঘ্য ৬৮ ফুট → প্রস্থ প্রায় ৩২.০৩ ফুট', () {
      final width = AreaFillSolver.solve(
        shape: LandShape.rectangle,
        known: [68, null],
        squareFeet: 5 * 435.6,
      );
      expect(width, closeTo(32.03, 0.01));
    });

    test('আয়তক্ষেত্র: প্রস্থ জানা থাকলে দৈর্ঘ্য বের হয়', () {
      final length = AreaFillSolver.solve(
        shape: LandShape.rectangle,
        known: [null, 20],
        squareFeet: 600,
      );
      expect(length, 30);
    });

    test('বর্গ ও বৃত্ত', () {
      expect(
        AreaFillSolver.solve(
          shape: LandShape.square,
          known: [null],
          squareFeet: 400,
        ),
        20,
      );
      expect(
        AreaFillSolver.solve(
          shape: LandShape.circle,
          known: [null],
          squareFeet: 314.159265,
        ),
        closeTo(10, 0.001),
      );
    });

    test('ত্রিভুজ (ভূমি ও উচ্চতা)', () {
      expect(
        AreaFillSolver.solve(
          shape: LandShape.triangle,
          known: [10, null],
          squareFeet: 50,
        ),
        10,
      );
    });

    test('ট্রাপিজিয়াম: উচ্চতা ও সমান্তরাল বাহু', () {
      // (10 + 20) * 4 / 2 = 60
      expect(
        AreaFillSolver.solve(
          shape: LandShape.trapezium,
          known: [10, 20, null],
          squareFeet: 60,
        ),
        4,
      );
      expect(
        AreaFillSolver.solve(
          shape: LandShape.trapezium,
          known: [10, null, 4],
          squareFeet: 60,
        ),
        20,
      );
    });

    test('ট্রাপিজিয়াম: বাহু ঋণাত্মক হয়ে গেলে null', () {
      expect(
        AreaFillSolver.solve(
          shape: LandShape.trapezium,
          known: [50, null, 4],
          squareFeet: 60,
        ),
        isNull,
      );
    });

    test('অজানা ঠিক একটা না হলে, শূন্য মাপ হলে বা সমর্থিত না হলে null', () {
      expect(
        AreaFillSolver.solve(
          shape: LandShape.rectangle,
          known: [null, null],
          squareFeet: 100,
        ),
        isNull,
      );
      expect(
        AreaFillSolver.solve(
          shape: LandShape.rectangle,
          known: [0, null],
          squareFeet: 100,
        ),
        isNull,
      );
      expect(
        AreaFillSolver.solve(
          shape: LandShape.rectangle,
          known: [10, null],
          squareFeet: 0,
        ),
        isNull,
      );
      expect(
        AreaFillSolver.solve(
          shape: LandShape.polygon,
          known: [null, 3, 4],
          squareFeet: 100,
        ),
        isNull,
      );
    });

    test('কোন আকৃতিতে কয়টি ঘর হলে সমর্থিত', () {
      expect(AreaFillSolver.supports(LandShape.rectangle, 2), isTrue);
      expect(AreaFillSolver.supports(LandShape.rectangle, 5), isFalse);
      expect(AreaFillSolver.supports(LandShape.triangle, 3), isFalse);
      expect(AreaFillSolver.supports(LandShape.polygon, 3), isFalse);
    });
  });
}
