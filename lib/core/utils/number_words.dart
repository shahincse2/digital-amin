/// সংখ্যাকে কথায় লেখে: বাংলায় "পাঁচ লক্ষ", ইংরেজিতে "five lakh"।
///
/// বাংলাদেশি হিসাব: হাজার, লক্ষ (১,০০,০০০), কোটি (১,০০,০০,০০০)।
/// ইনপুট ASCII অঙ্কের লেখা (যেমন `500000.25`); না পারলে `null`।
abstract final class NumberWords {
  /// পূর্ণ অংশে সর্বোচ্চ এত অঙ্ক; এর বেশি হলে `null`।
  static const int maxIntegerDigits = 15;

  static String? of(String ascii, {required bool bangla}) {
    final match = RegExp(r'^(\d*)(?:\.(\d*))?$').firstMatch(ascii.trim());
    if (match == null) return null;

    final integerText = match.group(1) ?? '';
    final fractionText = match.group(2) ?? '';
    if (integerText.isEmpty && fractionText.isEmpty) return null;
    if (integerText.length > maxIntegerDigits) return null;

    final integer = int.parse(integerText.isEmpty ? '0' : integerText);
    final words = bangla ? _Bangla() : _English();
    final buffer = StringBuffer(_integer(integer, words));

    if (fractionText.isNotEmpty) {
      buffer.write(' ${words.point}');
      for (final digit in fractionText.split('')) {
        buffer.write(' ${words.digits[int.parse(digit)]}');
      }
    }
    return buffer.toString();
  }

  static String _integer(int n, _Words w) {
    if (n == 0) return w.digits[0];

    final parts = <String>[];
    var rest = n;

    final crore = rest ~/ 10000000;
    rest %= 10000000;
    if (crore > 0) parts.add('${_integer(crore, w)} ${w.crore}');

    final lakh = rest ~/ 100000;
    rest %= 100000;
    if (lakh > 0) parts.add('${w.below100(lakh)} ${w.lakh}');

    final thousand = rest ~/ 1000;
    rest %= 1000;
    if (thousand > 0) parts.add('${w.below100(thousand)} ${w.thousand}');

    final hundred = rest ~/ 100;
    rest %= 100;
    if (hundred > 0) parts.add('${w.below100(hundred)} ${w.hundred}');

    if (rest > 0) parts.add(w.below100(rest));
    return parts.join(' ');
  }
}

abstract class _Words {
  List<String> get digits;

  String get point;

  String get crore;

  String get lakh;

  String get thousand;

  String get hundred;

  /// ১ থেকে ৯৯ এর নাম।
  String below100(int n);
}

class _Bangla implements _Words {
  @override
  final digits = const [
    'শূন্য',
    'এক',
    'দুই',
    'তিন',
    'চার',
    'পাঁচ',
    'ছয়',
    'সাত',
    'আট',
    'নয়',
  ];

  @override
  String get point => 'দশমিক';

  @override
  String get crore => 'কোটি';

  @override
  String get lakh => 'লক্ষ';

  @override
  String get thousand => 'হাজার';

  @override
  String get hundred => 'শত';

  @override
  String below100(int n) => _names[n];

  // বাংলায় ১ থেকে ৯৯ প্রতিটির আলাদা নাম; সূচক = সংখ্যা।
  static const _names = [
    '',
    'এক',
    'দুই',
    'তিন',
    'চার',
    'পাঁচ',
    'ছয়',
    'সাত',
    'আট',
    'নয়',
    'দশ',
    'এগারো',
    'বারো',
    'তেরো',
    'চৌদ্দ',
    'পনেরো',
    'ষোলো',
    'সতেরো',
    'আঠারো',
    'উনিশ',
    'বিশ',
    'একুশ',
    'বাইশ',
    'তেইশ',
    'চব্বিশ',
    'পঁচিশ',
    'ছাব্বিশ',
    'সাতাশ',
    'আটাশ',
    'ঊনত্রিশ',
    'ত্রিশ',
    'একত্রিশ',
    'বত্রিশ',
    'তেত্রিশ',
    'চৌত্রিশ',
    'পঁয়ত্রিশ',
    'ছত্রিশ',
    'সাঁইত্রিশ',
    'আটত্রিশ',
    'ঊনচল্লিশ',
    'চল্লিশ',
    'একচল্লিশ',
    'বিয়াল্লিশ',
    'তেতাল্লিশ',
    'চুয়াল্লিশ',
    'পঁয়তাল্লিশ',
    'ছেচল্লিশ',
    'সাতচল্লিশ',
    'আটচল্লিশ',
    'ঊনপঞ্চাশ',
    'পঞ্চাশ',
    'একান্ন',
    'বাহান্ন',
    'তেপ্পান্ন',
    'চুয়ান্ন',
    'পঞ্চান্ন',
    'ছাপ্পান্ন',
    'সাতান্ন',
    'আটান্ন',
    'ঊনষাট',
    'ষাট',
    'একষট্টি',
    'বাষট্টি',
    'তেষট্টি',
    'চৌষট্টি',
    'পঁয়ষট্টি',
    'ছেষট্টি',
    'সাতষট্টি',
    'আটষট্টি',
    'ঊনসত্তর',
    'সত্তর',
    'একাত্তর',
    'বাহাত্তর',
    'তিয়াত্তর',
    'চুয়াত্তর',
    'পঁচাত্তর',
    'ছিয়াত্তর',
    'সাতাত্তর',
    'আটাত্তর',
    'ঊনআশি',
    'আশি',
    'একাশি',
    'বিরাশি',
    'তিরাশি',
    'চুরাশি',
    'পঁচাশি',
    'ছিয়াশি',
    'সাতাশি',
    'অষ্টাশি',
    'ঊননব্বই',
    'নব্বই',
    'একানব্বই',
    'বিরানব্বই',
    'তিরানব্বই',
    'চুরানব্বই',
    'পঁচানব্বই',
    'ছিয়ানব্বই',
    'সাতানব্বই',
    'আটানব্বই',
    'নিরানব্বই',
  ];
}

class _English implements _Words {
  @override
  final digits = const [
    'zero',
    'one',
    'two',
    'three',
    'four',
    'five',
    'six',
    'seven',
    'eight',
    'nine',
  ];

  @override
  String get point => 'point';

  @override
  String get crore => 'crore';

  @override
  String get lakh => 'lakh';

  @override
  String get thousand => 'thousand';

  @override
  String get hundred => 'hundred';

  @override
  String below100(int n) {
    if (n < 20) return _small[n];
    final tens = _tens[n ~/ 10];
    return n % 10 == 0 ? tens : '$tens-${_small[n % 10]}';
  }

  static const _small = [
    '',
    'one',
    'two',
    'three',
    'four',
    'five',
    'six',
    'seven',
    'eight',
    'nine',
    'ten',
    'eleven',
    'twelve',
    'thirteen',
    'fourteen',
    'fifteen',
    'sixteen',
    'seventeen',
    'eighteen',
    'nineteen',
  ];
  static const _tens = [
    '',
    '',
    'twenty',
    'thirty',
    'forty',
    'fifty',
    'sixty',
    'seventy',
    'eighty',
    'ninety',
  ];
}
