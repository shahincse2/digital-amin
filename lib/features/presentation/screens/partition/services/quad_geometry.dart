import 'dart:math' as math;

/// চার বাহুর জমি (চতুর্ভুজ) ক-খ-গ-ঘ, চার বাহু ও একটি কর্ণ (ক–গ) দিয়ে ঠিক করা।
///
/// ক-কে মূলবিন্দু ধরে ক–খ বাহু সোজা ডানে রাখা হয়। ভাগের রেখা ক–খ বাহুর ও ঘ–গ বাহুর একই
/// অনুপাত `t`-এর দুই বিন্দু জোড়ে; অর্থাৎ ভাগগুলো ক–ঘ বাহু থেকে খ–গ বাহুর দিকে যায়।
/// দুই বাহু সমান্তরাল হলে ক্ষেত্রফল `t`-র সঙ্গে সরলরেখায় বাড়ে; না হলে বর্গীয় সমীকরণ হয়।
class QuadGeometry {
  const QuadGeometry._({
    required this.ab,
    required this.dc,
    required this.bx,
    required this.cx,
    required this.cy,
    required this.dx,
    required this.dy,
  });

  /// [ab] ক–খ, [bc] খ–গ, [cd] গ–ঘ, [da] ঘ–ক এবং [diagonal] ক–গ (ফুট)।
  ///
  /// মাপে চতুর্ভুজ না হলে, বা উত্তল (কোনো কোণ ১৮০°-র বেশি) না হলে [ArgumentError]।
  factory QuadGeometry.of({
    required double ab,
    required double bc,
    required double cd,
    required double da,
    required double diagonal,
  }) {
    for (final side in [ab, bc, cd, da, diagonal]) {
      if (!side.isFinite || side <= 0) {
        throw ArgumentError.value(side, 'side', 'must be positive');
      }
    }

    // ক (০,০), খ (ab,০); গ ধরা হয় উপরে (cy > ০)।
    final cx = (ab * ab + diagonal * diagonal - bc * bc) / (2 * ab);
    final cy2 = diagonal * diagonal - cx * cx;
    if (cy2 <= 1e-9) {
      throw ArgumentError('triangle ক-খ-গ is impossible');
    }
    final cy = math.sqrt(cy2);

    // ঘ বসে ক–গ রেখার উল্টো পাশে (খ-এর বিপরীতে), যাতে ক-খ-গ-ঘ ঘড়ির উল্টো দিকে ঘোরে।
    final ux = cx / diagonal;
    final uy = cy / diagonal;
    final along = (diagonal * diagonal + da * da - cd * cd) / (2 * diagonal);
    final across2 = da * da - along * along;
    if (across2 <= 1e-9) {
      throw ArgumentError('triangle ক-গ-ঘ is impossible');
    }
    final across = math.sqrt(across2);
    final dx = ux * along - uy * across;
    final dy = uy * along + ux * across;

    final geometry = QuadGeometry._(
      ab: ab,
      dc: cd,
      bx: ab,
      cx: cx,
      cy: cy,
      dx: dx,
      dy: dy,
    );
    if (!geometry._isConvex) {
      throw ArgumentError('quadrilateral must be convex');
    }
    return geometry;
  }

  /// চার বাহু আর খ–ঘ কর্ণ জানা থাকলে ক–গ কর্ণের দৈর্ঘ্য।
  ///
  /// কোণ এক ধাপ ঘুরিয়ে (খ, গ, ঘ, ক) নিলে খ–ঘ কর্ণই "প্রথম কর্ণ" হয়; তখন অন্য কর্ণ হলো ক–গ।
  /// মাপে আকার না হলে [ArgumentError]।
  static double acFromBd({
    required double ab,
    required double bc,
    required double cd,
    required double da,
    required double bd,
  }) => QuadGeometry.of(
    ab: bc,
    bc: cd,
    cd: da,
    da: ab,
    diagonal: bd,
  ).otherDiagonal;

  /// ক–খ বাহুর দৈর্ঘ্য।
  final double ab;

  /// ঘ–গ বাহুর দৈর্ঘ্য।
  final double dc;

  final double bx;
  final double cx;
  final double cy;
  final double dx;
  final double dy;

  double _cross(double ax, double ay, double bx, double by) =>
      ax * by - ay * bx;

  bool get _isConvex {
    // ক (০,০), খ (bx,০), গ (cx,cy), ঘ (dx,dy)
    final pts = [(0.0, 0.0), (bx, 0.0), (cx, cy), (dx, dy)];
    for (var i = 0; i < 4; i++) {
      final p = pts[i];
      final q = pts[(i + 1) % 4];
      final r = pts[(i + 2) % 4];
      final turn = _cross(q.$1 - p.$1, q.$2 - p.$2, r.$1 - q.$1, r.$2 - q.$2);
      if (turn <= 1e-9) return false;
    }
    return true;
  }

  // ক্ষেত্রফল S(t) = k1·t + k2·t², যেখানে ক ও ঘ থেকে t অনুপাতে দুই বাহুতে বিন্দু ধরা হয়।
  double get _k1 => 0.5 * (_cross(bx, 0, dx, dy) + _cross(cx, cy, dx, dy));

  double get _k2 => 0.5 * _cross(bx, 0, cx - dx, cy - dy);

  /// পুরো চতুর্ভুজের ক্ষেত্রফল (বর্গফুট)।
  double get areaSquareFeet => _k1 + _k2;

  /// ক–ঘ বাহু থেকে `t` অনুপাত পর্যন্ত অংশের ক্ষেত্রফল।
  double areaUpTo(double t) => _k1 * t + _k2 * t * t;

  /// মোট ক্ষেত্রফলের [fraction] অংশ কাটতে যে `t` লাগে (০ থেকে ১ এর বাইরেও চলে, বাড়তি ভাগে)।
  double tAtFraction(double fraction) {
    final target = fraction * areaSquareFeet;
    final disc = _k1 * _k1 + 4 * _k2 * target;
    if (disc < 0) return 1;
    return 2 * target / (_k1 + math.sqrt(disc));
  }

  /// `t` অনুপাতের ভাগের রেখার দৈর্ঘ্য (ফুট)।
  double cutLength(double t) {
    final px = t * bx;
    final qx = dx + t * (cx - dx);
    final qy = dy + t * (cy - dy);
    return math.sqrt((qx - px) * (qx - px) + qy * qy);
  }

  /// অন্য কর্ণ খ–ঘ-র দৈর্ঘ্য।
  double get otherDiagonal => math.sqrt((bx - dx) * (bx - dx) + dy * dy);

  /// ঘ–ক বাহুর দৈর্ঘ্য।
  double get da => math.sqrt(dx * dx + dy * dy);

  /// খ–গ বাহুর দৈর্ঘ্য।
  double get bc => math.sqrt((cx - bx) * (cx - bx) + cy * cy);
}
