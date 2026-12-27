import 'package:digital_amin/features/presentation/screens/plot/presentation/utils/plot_detail_text.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PlotDetailText.number', () {
    test('পূর্ণসংখ্যায় দশমিক নেই', () {
      expect(PlotDetailText.number(12), '12');
    });

    test('অপ্রয়োজনীয় শূন্য বাদ যায়', () {
      expect(PlotDetailText.number(12.5), '12.5');
      expect(PlotDetailText.number(3.456), '3.456');
    });
  });

  group('PlotDetailText.optional', () {
    test('null বা ফাঁকা হলে বার্তা', () {
      expect(PlotDetailText.optional(null), 'দেওয়া হয়নি');
      expect(PlotDetailText.optional('  '), 'দেওয়া হয়নি');
    });

    test('মান থাকলে সেটাই', () {
      expect(PlotDetailText.optional('রহিম'), 'রহিম');
    });
  });
}
