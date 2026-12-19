import 'dart:math' as math;

import '../models/land_shape.dart';

/// মোট ক্ষেত্রফল জানা থাকলে একটি অজানা মাপ বের করে (UI ছাড়া, তাই টেস্ট করা যায়)।
abstract final class AreaFillSolver {
  /// [shape]-এর [groupCount] টি মাপের ঘর থাকলে এই আকৃতিতে অজানা মাপ বের করা যায় কি না।
  ///
  /// আয়তক্ষেত্র (২), বর্গ (১), বৃত্ত (১), ত্রিভুজ ভূমি-উচ্চতা (২), ট্রাপিজিয়াম (৩)।
  /// বহুভুজ ও "৩ বাহুর" ত্রিভুজে একাধিক উত্তর হয়, তাই সেগুলো নেই।
  static bool supports(LandShape shape, int groupCount) => switch (shape) {
    LandShape.rectangle => groupCount == 2,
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
    // দুই মাপের আকৃতিতে (আয়তক্ষেত্র, ত্রিভুজ) অন্য মাপটি।
    final other = known.length == 2 ? known[1 - index] : null;

    final result = switch (shape) {
      LandShape.rectangle => squareFeet / other!,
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
}
