import 'package:flutter/foundation.dart' show listEquals;

/// ট্রাপিজিয়াম/ত্রিভুজের ছবির মাপজোখ (UI ও PDF দুই জায়গায় একই)।
///
/// উপরের বাহু [topLength], নিচের বাহু [bottomLength] (ত্রিভুজে একটা ০)। বড় বাহুটা
/// `width - 2 * padding` জুড়ে আঁকা হয়, ছোটটা মাঝে বসে। ভাগগুলো উপর ও নিচের বাহুকে একই
/// অনুপাতে কাটে, তাই প্রতিটি টুকরো সোজা চার (বা তিন) কোণা।
class TaperGeometry {
  const TaperGeometry._({
    required this.topLength,
    required this.bottomLength,
    required this.width,
    required this.weights,
    required this.fractions,
    required this.topX0,
    required this.topPx,
    required this.bottomX0,
    required this.bottomPx,
  });

  /// [weights] প্রতিটি ঘরের আপেক্ষিক মাপ (ভাগের ক্ষেত্রফল); যোগফলে ভাগ করে অনুপাত হয়।
  factory TaperGeometry.of({
    required double topLength,
    required double bottomLength,
    required List<double> weights,
    required double width,
    double padding = 28,
  }) {
    final longest = topLength > bottomLength ? topLength : bottomLength;
    final scale = longest <= 0 ? 0.0 : (width - 2 * padding) / longest;
    final topPx = topLength * scale;
    final bottomPx = bottomLength * scale;

    final sum = weights.fold<double>(0, (a, b) => a + b);
    final fractions = <double>[0];
    for (final w in weights) {
      final step = sum <= 0 ? 1 / weights.length : w / sum;
      fractions.add(fractions.last + step);
    }

    return TaperGeometry._(
      topLength: topLength,
      bottomLength: bottomLength,
      width: width,
      weights: List.unmodifiable(weights),
      fractions: List.unmodifiable(fractions),
      topX0: (width - topPx) / 2,
      topPx: topPx,
      bottomX0: (width - bottomPx) / 2,
      bottomPx: bottomPx,
    );
  }

  final double topLength;
  final double bottomLength;
  final double width;
  final List<double> weights;

  /// সীমার অনুপাত (০ থেকে ১), ঘরের সংখ্যা + ১টি।
  final List<double> fractions;

  final double topX0;
  final double topPx;
  final double bottomX0;
  final double bottomPx;

  int get cellCount => weights.length;

  /// [i]-তম সীমার x, উপরের ও নিচের বাহুতে।
  double topX(int i) => topX0 + fractions[i] * topPx;

  double bottomX(int i) => bottomX0 + fractions[i] * bottomPx;

  List<double> get topXs => [for (var i = 0; i <= cellCount; i++) topX(i)];

  List<double> get bottomXs => [
    for (var i = 0; i <= cellCount; i++) bottomX(i),
  ];

  /// [i]-তম ঘরের মাঝামাঝি x।
  double centerX(int i) =>
      (topX(i) + topX(i + 1) + bottomX(i) + bottomX(i + 1)) / 4;

  /// [i]-তম ঘরের গড় প্রস্থ।
  double cellWidth(int i) =>
      ((topX(i + 1) - topX(i)) + (bottomX(i + 1) - bottomX(i))) / 2;

  @override
  bool operator ==(Object other) =>
      other is TaperGeometry &&
      other.topLength == topLength &&
      other.bottomLength == bottomLength &&
      other.width == width &&
      listEquals(other.weights, weights);

  @override
  int get hashCode =>
      Object.hash(topLength, bottomLength, width, Object.hashAll(weights));
}
