import 'package:digital_amin/features/presentation/screens/calculator/services/heron_area.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('heronArea', () {
    test('৩-৪-৫ ত্রিভুজ = ৬', () {
      expect(heronArea(3, 4, 5), closeTo(6, 1e-9));
    });

    test('সমবাহু ত্রিভুজ ১০ → ৪৩.৩০১', () {
      expect(heronArea(10, 10, 10), closeTo(43.30127, 1e-4));
    });

    test('ত্রিভুজ তৈরি না হলে FormatException', () {
      expect(() => heronArea(1, 2, 10), throwsFormatException);
    });

    test('একই সরলরেখায় (a + b = c) হলে FormatException', () {
      expect(() => heronArea(3, 4, 7), throwsFormatException);
    });
  });
}
