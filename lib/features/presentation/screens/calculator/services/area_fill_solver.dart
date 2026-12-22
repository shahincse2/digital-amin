import 'dart:math' as math;

import '../models/land_shape.dart';

/// মোট ক্ষেত্রফল জানা থাকলে একটি অজানা মাপ বের করে (UI ছাড়া, তাই টেস্ট করা যায়)।
abstract final class AreaFillSolver {
  /// [shape]-এর [groupCount] টি মাপের ঘর থাকলে এই আকৃতিতে অজানা মাপ বের করা যায় কি না।
  ///
  /// আয়তক্ষেত্র (২; "৪ বাহু + কর্ণ" হলে ৫, সেখানে শুধু কর্ণ অজানা থাকতে পারে), বর্গ (১), বৃত্ত (১), ত্রিভুজ ভূমি-উচ্চতা (২), ট্রাপিজিয়াম (৩)।
  /// বহুভুজ ও "৩ বাহুর" ত্রিভুজে একাধিক উত্তর হয়, তাই সেগুলো নেই।
  static bool supports(LandShape shape, int groupCount) => switch (shape) {
    LandShape.rectangle => groupCount == 2 || groupCount == 5,
    LandShape.square => groupCount == 1,
    LandShape.circle => groupCount == 1,
    LandShape.triangle => groupCount == 2,
    LandShape.trapezium => groupCount == 3,
    LandShape.polygon => false,
  };

  /// অজানা মাপটি ফুটে দেয়।
  ///
  /// [known]-এ প্রতিটি মাপ ফুটে; যেটা অজানা সেটা `null` (ঠিক একটাই)।
  /// [squareFeet] = এই আকৃতিটির ক্ষেত্রফল। না পারলে (ভুল ঘর, শূন্য মাপ, মেলে না) `null`।
  static double? solve({
    required LandShape shape,
    required List<double?> known,
    required double squareFeet,
  }) {
    if (squareFeet <= 0 || !supports(shape, known.length)) return null;

    final unknown = [
      for (var i = 0; i < known.length; i++)
        if (known[i] == null) i,
    ];
    if (unknown.length != 1) return null;
    if (known.any((value) => value != null && value <= 0)) return null;

    final index = unknown.single;
    // "৪ বাহু + কর্ণ"-এ শুধু কর্ণ (শেষ ঘর) বের করা যায়।
    if (known.length == 5 && index != 4) return null;
    // দুই মাপের আকৃতিতে (আয়তক্ষেত্র, ত্রিভুজ) অন্য মাপটি।
    final other = known.length == 2 ? known[1 - index] : null;

    final result = switch (shape) {
      LandShape.rectangle =>
        known.length == 5 ? _diagonal(known, squareFeet) : squareFeet / other!,
      LandShape.square => math.sqrt(squareFeet),
      LandShape.circle => math.sqrt(squareFeet / math.pi),
      LandShape.triangle => 2 * squareFeet / other!,
      LandShape.trapezium => _trapezium(index, known, squareFeet),
      LandShape.polygon => null,
    };

    if (result == null || !result.isFinite || result <= 0) return null;
    return result;
  }

  /// ট্রাপিজিয়াম: [parallel1, parallel2, উচ্চতা]।
  static double? _trapezium(int index, List<double?> known, double squareFeet) {
    if (index == 2) return 2 * squareFeet / (known[0]! + known[1]!);
    final otherParallel = known[1 - index]!;
    return 2 * squareFeet / known[2]! - otherParallel;
  }

  /// "৪ বাহু + কর্ণ": [উত্তর, পূর্ব, দক্ষিণ, পশ্চিম, কর্ণ]; কর্ণ বের করে।
  ///
  /// কর্ণ দিয়ে জমি দুই ত্রিভুজে ভাগ হয় (উত্তর+পূর্ব ও দক্ষিণ+পশ্চিম)। কর্ণ বাড়ালে
  /// ক্ষেত্রফল আগে বাড়ে, তারপর কমে, তাই একই ক্ষেত্রফলে দুটি কর্ণ মিলতে পারে।
  /// এখানে লম্বা কর্ণটা নেওয়া হয় (আয়তক্ষেত্রের কাছাকাছি আকারে দুটো প্রায় সমান);
  /// লম্বা দিকে না মিললে ছোট দিকেরটা। বাহুগুলো দিয়ে ক্ষেত্রফলটা
  /// সর্বোচ্চের চেয়ে বেশি বা সর্বনিম্নের চেয়ে কম হলে `null`।
  static double? _diagonal(List<double?> known, double squareFeet) {
    final north = known[0]!;
    final east = known[1]!;
    final south = known[2]!;
    final west = known[3]!;

    double area(double p) =>
        _triangle(north, east, p) + _triangle(south, west, p);

    final low = math.max((north - east).abs(), (south - west).abs());
    final high = math.min(north + east, south + west);
    if (low >= high) return null;

    final (peak, peakArea) = _peak(north, east, south, west);

    if (squareFeet > peakArea * (1 + 1e-9)) return null;
    if (squareFeet >= peakArea * (1 - 1e-9)) return peak;

    // সর্বোচ্চ বিন্দুর পরে ক্ষেত্রফল কমে (লম্বা কর্ণ), আগে বাড়ে (ছোট কর্ণ)।
    // লম্বা দিকে মিললে সেটা; না মিললে ছোট দিকে খুঁজি।
    if (squareFeet >= area(high)) {
      return _bisect(area, squareFeet, peak, high, decreasing: true);
    }
    if (squareFeet >= area(low)) {
      return _bisect(area, squareFeet, low, peak, decreasing: false);
    }
    return null;
  }

  /// [from]..[to]-তে একটানা বাড়ে বা কমে এমন [area]-র মান [target] যেখানে, সেই কর্ণ।
  static double _bisect(
    double Function(double) area,
    double target,
    double from,
    double to, {
    required bool decreasing,
  }) {
    var low = from;
    var high = to;
    for (var i = 0; i < 100; i++) {
      final mid = (low + high) / 2;
      final tooBig = area(mid) > target;
      // কমতে থাকলে ক্ষেত্রফল বেশি মানে আরও ডানে যেতে হবে; বাড়তে থাকলে উল্টো।
      if (tooBig == decreasing) {
        low = mid;
      } else {
        high = mid;
      }
    }
    return (low + high) / 2;
  }

  /// চার বাহু দিয়ে সর্বোচ্চ যে ক্ষেত্রফল হয় (বর্গফুট); [known]-এ ৫টি ঘর, শেষটা (কর্ণ) যা-ই হোক।
  ///
  /// বাহু ঠিক না থাকলে বা ত্রিভুজ বানানো না গেলে `null`।
  static double? maxArea(List<double?> known) => _range(known)?.$2;

  /// চার বাহু দিয়ে সর্বনিম্ন যে ক্ষেত্রফল হয় (দুই ত্রিভুজের যোগফল ধরে); না পারলে `null`।
  static double? minArea(List<double?> known) => _range(known)?.$1;

  /// যে কর্ণে চার বাহু দিয়ে সর্বোচ্চ ক্ষেত্রফল হয়; মোট জমি এর চেয়ে বেশি হলে এটাই সবচেয়ে কাছের কর্ণ।
  ///
  /// বাহু ঠিক না থাকলে বা ত্রিভুজ বানানো না গেলে `null`।
  static double? peakDiagonal(List<double?> known) {
    if (_range(known) == null) return null;
    return _peak(known[0]!, known[1]!, known[2]!, known[3]!).$1;
  }

  /// (সর্বনিম্ন, সর্বোচ্চ) ক্ষেত্রফল।
  static (double, double)? _range(List<double?> known) {
    if (known.length != 5) return null;
    final sides = [for (var i = 0; i < 4; i++) known[i]];
    if (sides.any((side) => side == null || side <= 0)) return null;

    final north = sides[0]!;
    final east = sides[1]!;
    final south = sides[2]!;
    final west = sides[3]!;
    final low = math.max((north - east).abs(), (south - west).abs());
    final high = math.min(north + east, south + west);
    if (low >= high) return null;

    double area(double p) =>
        _triangle(north, east, p) + _triangle(south, west, p);
    final max = _peak(north, east, south, west).$2;
    return (math.min(area(low), area(high)), max);
  }

  /// কর্ণ বদলালে ক্ষেত্রফল সবচেয়ে বেশি যেখানে: (কর্ণ, ক্ষেত্রফল) (ত্রিফালি অনুসন্ধান)।
  static (double, double) _peak(
    double north,
    double east,
    double south,
    double west,
  ) {
    double area(double p) =>
        _triangle(north, east, p) + _triangle(south, west, p);

    var a = math.max((north - east).abs(), (south - west).abs());
    var b = math.min(north + east, south + west);
    for (var i = 0; i < 100; i++) {
      final m1 = a + (b - a) / 3;
      final m2 = b - (b - a) / 3;
      if (area(m1) < area(m2)) {
        a = m1;
      } else {
        b = m2;
      }
    }
    final peak = (a + b) / 2;
    return (peak, area(peak));
  }

  /// তিন বাহুর ত্রিভুজের ক্ষেত্রফল; ত্রিভুজ না হলে ০ (ছোট ভুলে ভাঙে না)।
  static double _triangle(double a, double b, double c) {
    final s = (a + b + c) / 2;
    final value = s * (s - a) * (s - b) * (s - c);
    return value <= 0 ? 0 : math.sqrt(value);
  }
}
