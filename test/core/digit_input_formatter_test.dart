import 'package:digital_amin/core/utils/digit_input_formatter.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

TextEditingValue _edit(DigitInputFormatter f, String text) {
  return f.formatEditUpdate(
    TextEditingValue.empty,
    TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    ),
  );
}

void main() {
  const bangla = DigitInputFormatter.integer(style: DigitStyle.bangla);
  const english = DigitInputFormatter.integer(style: DigitStyle.english);
  const decimal = DigitInputFormatter.decimal(style: DigitStyle.bangla);

  test('ইংরেজি অঙ্ক বাংলা স্টাইলে বদলায়', () {
    expect(_edit(bangla, '1234').text, '১২৩৪');
  });

  test('বাংলা অঙ্ক ইংরেজি স্টাইলে বদলায়', () {
    expect(_edit(english, '১২৩৪').text, '1234');
  });

  test('অক্ষর, চিহ্ন ও দশমিক বাদ যায় (পূর্ণ সংখ্যায়)', () {
    expect(_edit(bangla, '12ক/৩.৪ ').text, '১২৩৪');
  });

  test('দশমিকে একটি বিন্দু থাকে', () {
    expect(_edit(decimal, '6.8.5').text, '৬.৮৫');
  });

  test('কার্সর ঠিক জায়গায় থাকে', () {
    final result = bangla.formatEditUpdate(
      TextEditingValue.empty,
      const TextEditingValue(
        text: '1a2',
        selection: TextSelection.collapsed(offset: 2),
      ),
    );
    expect(result.text, '১২');
    expect(result.selection.baseOffset, 1);
  });

  test('style না দিলে সেটিংসের (currentDigitStyle) অঙ্ক চলে', () {
    addTearDown(() => currentDigitStyle = DigitStyle.bangla);
    const auto = DigitInputFormatter.integer();

    currentDigitStyle = DigitStyle.english;
    expect(_edit(auto, '১২৩').text, '123');

    currentDigitStyle = DigitStyle.bangla;
    expect(_edit(auto, '123').text, '১২৩');
  });
}
