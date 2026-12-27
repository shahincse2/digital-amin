import 'package:digital_amin/features/presentation/screens/land_price/utils/taka_text.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('টাকার অঙ্ক (লক্ষ-কোটি কমা)', () {
    test('ছোট সংখ্যায় কমা নেই', () {
      expect(TakaText.format(0), '0');
      expect(TakaText.format(999), '999');
    });

    test('হাজার, লক্ষ, কোটি', () {
      expect(TakaText.format(1000), '1,000');
      expect(TakaText.format(12345), '12,345');
      expect(TakaText.format(100000), '1,00,000');
      expect(TakaText.format(1000000), '10,00,000');
      expect(TakaText.format(10000000), '1,00,00,000');
    });

    test('গোল হয় না: ৩ দশমিক পর্যন্ত দেখায়', () {
      expect(TakaText.format(8264462.81), '82,64,462.81');
      expect(TakaText.format(12345.4), '12,345.4');
      expect(TakaText.format(8264462.8099), '82,64,462.81');
      expect(TakaText.format(1234.5678), '1,234.568');
    });

    test('১ টাকার কম হলেও দশমিক থাকে', () {
      expect(TakaText.format(0.5), '0.5');
    });
  });
}
