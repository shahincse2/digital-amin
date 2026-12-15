import 'package:digital_amin/core/utils/decimal_text.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('DecimalText.trimmed', () {
    test('ঠিক মাঝখানের মান উপরে গোল হয় (১ একর = ৩.০২৫ বিঘা)', () {
      expect(DecimalText.trimmed(43560 / 14400), '3.03');
      expect(DecimalText.trimmed(0.375), '0.38');
      expect(DecimalText.trimmed(1.005), '1.01');
    });

    test('অপ্রয়োজনীয় শূন্য ও দশমিক বাদ যায়', () {
      expect(DecimalText.trimmed(100), '100');
      expect(DecimalText.trimmed(43560), '43560');
      expect(DecimalText.trimmed(2.5), '2.5');
      expect(DecimalText.trimmed(0), '0');
    });

    test('সাধারণ গোল', () {
      expect(DecimalText.trimmed(11.4784), '11.48');
      expect(DecimalText.trimmed(0.0021), '0');
      expect(DecimalText.trimmed(3.456), '3.46');
    });

    test('১০০ শতক (প্রায় ১০০.০০০…০১) পূর্ণসংখ্যা দেখায়', () {
      expect(DecimalText.trimmed(43560 / 435.6), '100');
    });

    test('৪ দশমিক', () {
      expect(DecimalText.trimmed(0.12345, digits: 4), '0.1235');
      expect(DecimalText.trimmed(1.5, digits: 4), '1.5');
    });

    test('খুব বড় সংখ্যায় পূর্ণ অংশ নষ্ট হয় না', () {
      expect(DecimalText.trimmed(123456789012345), '123456789012345');
    });
  });

  group('DecimalText.fixed', () {
    test('শেষে শূন্যসহ ২ ঘর', () {
      expect(DecimalText.fixed(12), '12.00');
      expect(DecimalText.fixed(314.159265), '314.16');
    });
  });
}
