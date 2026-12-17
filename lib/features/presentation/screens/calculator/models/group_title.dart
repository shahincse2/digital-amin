import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/core/utils/number_parser.dart';

/// মাপের ঘরের নাম। সেভ হয় ভাষা-নিরপেক্ষ "কী" হিসেবে (যেমন `length`),
/// আর দেখানোর সময় বেছে নেওয়া ভাষায় বদলে নেওয়া হয়। তাই ভাষা বদলালেও
/// আগে সেভ করা প্লট ঠিক ভাষায় দেখায়।
abstract final class GroupTitle {
  static const length = 'length';
  static const width = 'width';
  static const side = 'side';
  static const base = 'base';
  static const height = 'height';
  static const side1 = 'side1';
  static const side2 = 'side2';
  static const side3 = 'side3';
  static const parallel1 = 'parallel1';
  static const parallel2 = 'parallel2';
  static const radius = 'radius';
  static const north = 'north';
  static const east = 'east';
  static const south = 'south';
  static const west = 'west';
  static const diagonal = 'diagonal';

  /// বহুভুজের [number] নম্বর ত্রিভুজের [sideNumber] নম্বর বাহু।
  static String triangleSide(int number, int sideNumber) =>
      'triangle:$number:$sideNumber';

  /// [key]-কে বেছে নেওয়া ভাষার নামে বদলায়।
  ///
  /// চেনা না গেলে (যেমন আগের সংস্করণে সেভ করা বাংলা নাম) যেমন আছে তেমন দেয়।
  static String display(String key) {
    final l10n = appL10n;
    final known = switch (_canonical(key)) {
      length => l10n.fieldLength,
      width => l10n.fieldWidth,
      side => l10n.fieldSide,
      base => l10n.fieldBase,
      height => l10n.fieldHeight,
      side1 => l10n.fieldSide1,
      side2 => l10n.fieldSide2,
      side3 => l10n.fieldSide3,
      parallel1 => l10n.fieldParallel1,
      parallel2 => l10n.fieldParallel2,
      radius => l10n.fieldRadius,
      north => l10n.fieldNorth,
      east => l10n.fieldEast,
      south => l10n.fieldSouth,
      west => l10n.fieldWest,
      diagonal => l10n.fieldDiagonal,
      _ => null,
    };
    if (known != null) return known;

    final triangle = _triangle(key);
    if (triangle != null) {
      return l10n.fieldTriangleSide(
        triangle.$1.toString().localized,
        triangle.$2.toString().localized,
      );
    }
    return key;
  }

  // আগের সংস্করণে সেভ হওয়া বাংলা নাম (ডেটা না হারাতে)।
  static const _legacy = {
    'দৈর্ঘ্য': length,
    'প্রস্থ': width,
    'এক পাশ': side,
    'ভূমি': base,
    'উচ্চতা': height,
    'প্রথম সমান্তরাল বাহু': parallel1,
    'দ্বিতীয় সমান্তরাল বাহু': parallel2,
    'ব্যাসার্ধ': radius,
    'উত্তর আইল': north,
    'পূর্ব আইল': east,
    'দক্ষিণ আইল': south,
    'পশ্চিম আইল': west,
    'কর্ণ': diagonal,
  };

  static String _canonical(String key) {
    final legacy = _legacy[key];
    if (legacy != null) return legacy;
    return switch (NumberParser.normalize(key)) {
      'বাহু1' => side1,
      'বাহু2' => side2,
      'বাহু3' => side3,
      _ => key,
    };
  }

  /// `triangle:2:3` বা পুরোনো `ত্রিভুজ 2 — বাহু 3` থেকে (ত্রিভুজ, বাহু)।
  static (int, int)? _triangle(String key) {
    final modern = RegExp(r'^triangle:(\d+):(\d+)$').firstMatch(key);
    final old = RegExp(
      r'^ত্রিভুজ\s*([\d০-৯]+)\s*—\s*বাহু\s*([\d০-৯]+)$',
    ).firstMatch(key);
    final match = modern ?? old;
    if (match == null) return null;

    final number = int.tryParse(NumberParser.normalize(match.group(1)!));
    final sideNumber = int.tryParse(NumberParser.normalize(match.group(2)!));
    if (number == null || sideNumber == null) return null;
    return (number, sideNumber);
  }
}
