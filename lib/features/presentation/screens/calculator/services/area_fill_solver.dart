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
  /// এখানে লম্বা কর্ণটা নেওয়া হয় (আয়তক্ষেত্রের কাছাকাছি আকারে দুটো প্রায় সমান)।
  /// বাহুগুলো দিয়ে এত বড় ক্ষেত্রফল হয় না হলে `null`।
  static double? _diagonal(List<double?> known, double squareFeet) {
    final north = known[0]!;
    final east = known[1]!;
    final south = known[2]!;
    final west = known[3]!;

    double area(double p) =>
        _triangle(north, east, p) + _triangle(south, west, p);

    var low = math.max((north - east).abs(), (south - west).abs());
    var high = math.min(north + east, south + west);
    if (low >= high) return null;

    // সর্বোচ্চ ক্ষেত্রফলের কর্ণ খোঁজা (ত্রিফালি অনুসন্ধান)।
    var a = low;
    var b = high;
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
    final peakArea = area(peak);

    if (squareFeet > peakArea * (1 + 1e-9)) return null;
    if (squareFeet >= peakArea * (1 - 1e-9)) return peak;

    // সর্বোচ্চ বিন্দুর পরে ক্ষেত্রফল কমতে থাকে; সেখানে বাইসেকশন।
    low = peak;
    for (var i = 0; i < 100; i++) {
      final mid = (low + high) / 2;
      if (area(mid) > squareFeet) {
        low = mid;
      } else {
        high = mid;
      }
    }
    return (low + high) / 2;
  }

  /// তিন বাহুর ত্রিভুজের ক্ষেত্রফল; ত্রিভুজ না হলে ০ (ছোট ভুলে ভাঙে না)।
  static double _triangle(double a, double b, double c) {
    final s = (a + b + c) / 2;
    final value = s * (s - a) * (s - b) * (s - c);
    return value <= 0 ? 0 : math.sqrt(value);
  }
}
