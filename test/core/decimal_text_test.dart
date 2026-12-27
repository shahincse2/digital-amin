import 'package:digital_amin/core/utils/decimal_text.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('DecimalText.trimmed', () {
    test('ডিফল্ট ৩ দশমিক: ১ একর = ৩.০২৫ বিঘা গোল ছাড়াই দেখায়', () {
      expect(DecimalText.trimmed(43560 / 14400), '3.025');
      expect(DecimalText.trimmed(0.375), '0.375');
      expect(DecimalText.trimmed(1.005), '1.005');
    });

    test('ঠিক মাঝখানের মান উপরে গোল হয় (২ ঘর চাইলে)', () {
      expect(DecimalText.trimmed(43560 / 14400, digits: 2), '3.03');
      expect(DecimalText.trimmed(0.375, digits: 2), '0.38');
      expect(DecimalText.trimmed(1.0005), '1.001');
    });

    test('অপ্রয়োজনীয় শূন্য ও দশমিক বাদ যায়', () {
      expect(DecimalText.trimmed(100), '100');
      expect(DecimalText.trimmed(43560), '43560');
      expect(DecimalText.trimmed(2.5), '2.5');
      expect(DecimalText.trimmed(0), '0');
    });

    test('সাধারণ গোল', () {
      expect(DecimalText.trimmed(11.4784), '11.478');
      expect(DecimalText.trimmed(0.0021), '0.002');
      expect(DecimalText.trimmed(0.0004), '0');
      expect(DecimalText.trimmed(3.4567), '3.457');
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

  group('DecimalText.grouped', () {
    test('হাজারের কমা বসে', () {
      expect(DecimalText.grouped(14400), '14,400');
      expect(DecimalText.grouped(14374.8), '14,374.8');
      expect(DecimalText.grouped(1234567.5), '1,234,567.5');
    });

    test('ছোট সংখ্যায় কমা নেই', () {
      expect(DecimalText.grouped(999), '999');
      expect(DecimalText.grouped(0.5), '0.5');
    });
  });

  group('DecimalText.fixed', () {
    test('শেষে শূন্যসহ ২ ঘর', () {
      expect(DecimalText.fixed(12), '12.00');
      expect(DecimalText.fixed(314.159265), '314.16');
    });
  });
}
