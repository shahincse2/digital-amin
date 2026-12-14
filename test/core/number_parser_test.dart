import 'package:digital_amin/core/utils/number_parser.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NumberParser.tryParse', () {
    test('ইংরেজি অঙ্ক', () {
      expect(NumberParser.tryParse('123'), 123);
      expect(NumberParser.tryParse('12.5'), 12.5);
    });

    test('বাংলা অঙ্ক', () {
      expect(NumberParser.tryParse('১২৩'), 123);
      expect(NumberParser.tryParse('১২.৫'), 12.5);
      expect(NumberParser.tryParse('০'), 0);
    });

    test('আরবি অঙ্ক', () {
      expect(NumberParser.tryParse('١٢٣'), 123);
    });

    test('কমা ও ফাঁকা বাদ যায়', () {
      expect(NumberParser.tryParse('1,234.5'), 1234.5);
      expect(NumberParser.tryParse(' ৫ '), 5);
    });

    test('ঋণাত্মক সংখ্যা পার্স হয় (যাচাই কলারের দায়িত্ব)', () {
      expect(NumberParser.tryParse('-3'), -3);
    });

    test('ভুল ইনপুটে null', () {
      expect(NumberParser.tryParse(''), isNull);
      expect(NumberParser.tryParse('   '), isNull);
      expect(NumberParser.tryParse('abc'), isNull);
      expect(NumberParser.tryParse('1.2.3'), isNull);
      expect(NumberParser.tryParse('Infinity'), isNull);
      expect(NumberParser.tryParse('NaN'), isNull);
    });
  });
}
