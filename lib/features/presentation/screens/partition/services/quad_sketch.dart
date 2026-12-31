import 'dart:math' as math;

import 'quad_geometry.dart';

/// চতুর্ভুজের ছবির মাপজোখ (পর্দা ও PDF দুই জায়গায় একই)।
///
/// উপরে ক–খ, নিচে ঘ–গ, বাঁয়ে ঘ–ক, ডানে খ–গ; আসল মাপের অনুপাতে আঁকা, তাই বাঁকা আকার বাঁকাই দেখায়।
/// ভাগের রেখা ক–খ ও ঘ–গ বাহুর একই অনুপাতের দুই বিন্দু জোড়ে।
class QuadSketch {
  const QuadSketch._({
    required this.geometry,
    required this.boundaries,
    required this.rotated,
    required this.width,
    required this.height,
    required this.scale,
    required this.originX,
    required this.originY,
  });

  /// [boundaries] ভাগের সীমার অনুপাত (০–১), ঘর + ১টি। [maxHeight] ছবির সর্বোচ্চ উচ্চতা।
  factory QuadSketch.of({
    required QuadGeometry geometry,
    required List<double> boundaries,
    required double width,
    bool rotated = false,
    required double maxHeight,
    double padding = 24,
  }) {
    final xs = [0.0, geometry.bx, geometry.cx, geometry.dx];
    final ys = [0.0, 0.0, geometry.cy, geometry.dy];
    final minX = xs.reduce(math.min);
    final maxX = xs.reduce(math.max);
    final maxY = ys.reduce(math.max);

    final spanX = maxX - minX;
    final availW = math.max(width - 2 * padding, 1);
    final availH = math.max(maxHeight - 2 * padding, 1);
    final scale = math.min(availW / spanX, availH / maxY);
    final drawnW = spanX * scale;

    return QuadSketch._(
      geometry: geometry,
      boundaries: [for (final t in boundaries) t.clamp(0.0, 1.0)],
      rotated: rotated,
      width: width,
      height: maxY * scale + 2 * padding,
      scale: scale,
      originX: (width - drawnW) / 2 - minX * scale,
      originY: padding,
    );
  }

  /// আকার সবসময় আসল কোণ-ক্রমে (ক উপরে-বাঁয়ে, খ উপরে-ডানে…) আঁকা হয়, কখনো ঘোরে না।
  final QuadGeometry geometry;

  /// ভাগের সীমার অনুপাত (০–১)।
  final List<double> boundaries;

  /// `false`: সীমার রেখা ক–খ ও ঘ–গ বাহুর বিন্দু জোড়ে (সবার ভাগ ক–খ ও গ–ঘ বাহু ছোঁয়)।
  /// `true`: রেখা খ–গ ও ক–ঘ বাহুর বিন্দু জোড়ে (সবার ভাগ খ–গ ও ঘ–ক বাহু ছোঁয়)।
  final bool rotated;
  final double width;
  final double height;
  final double scale;
  final double originX;
  final double originY;

  int get cellCount => boundaries.length - 1;

  (double, double) _at(double x, double y) =>
      (originX + x * scale, originY + y * scale);

  (double, double) get a => _at(0, 0);

  (double, double) get b => _at(geometry.bx, 0);

  (double, double) get c => _at(geometry.cx, geometry.cy);

  (double, double) get d => _at(geometry.dx, geometry.dy);

  /// চার কোণ ক, খ, গ, ঘ।
  List<(double, double)> get corners => [a, b, c, d];

  /// [i]-তম সীমার প্রথম বিন্দু: ক–খ বাহুতে (ঘোরানো হলে খ–গ বাহুতে, খ থেকে গ-র দিকে)।
  (double, double) p(int i) {
    final t = boundaries[i];
    final g = geometry;
    if (rotated) {
      return _at(g.bx + t * (g.cx - g.bx), t * g.cy);
    }
    return _at(g.bx * t, 0);
  }

  /// [i]-তম সীমার দ্বিতীয় বিন্দু: ঘ–গ বাহুতে (ঘোরানো হলে ক–ঘ বাহুতে, ক থেকে ঘ-র দিকে)।
  (double, double) q(int i) {
    final t = boundaries[i];
    final g = geometry;
    if (rotated) {
      return _at(t * g.dx, t * g.dy);
    }
    return _at(g.dx + t * (g.cx - g.dx), g.dy + t * (g.cy - g.dy));
  }

  /// [i]-তম ঘরের চার কোণ (ঘড়ির কাঁটার দিকে)।
  List<(double, double)> cell(int i) => [p(i), p(i + 1), q(i + 1), q(i)];

  /// [i]-তম ঘরের কেন্দ্র।
  (double, double) center(int i) {
    final pts = cell(i);
    return (
      pts.fold<double>(0, (s, e) => s + e.$1) / 4,
      pts.fold<double>(0, (s, e) => s + e.$2) / 4,
    );
  }

  /// [i]-তম ঘরের মোটামুটি প্রস্থ (উপর ও নিচের বাহুর গড়)।
  double cellWidth(int i) {
    double dist((double, double) u, (double, double) v) => math.sqrt(
      (u.$1 - v.$1) * (u.$1 - v.$1) + (u.$2 - v.$2) * (u.$2 - v.$2),
    );
    return (dist(p(i), p(i + 1)) + dist(q(i), q(i + 1))) / 2;
  }

  /// চার বাহুর (ক–খ, খ–গ, গ–ঘ, ঘ–ক) নাম বসানোর বিন্দু: বাহুর মাঝ থেকে আকারের বাইরের দিকে [gap] দূরে।
  List<(double, double)> sideSpots(double gap) {
    final pts = corners;
    final cx = pts.fold<double>(0, (s, e) => s + e.$1) / 4;
    final cy = pts.fold<double>(0, (s, e) => s + e.$2) / 4;
    return [
      for (var i = 0; i < 4; i++)
        () {
          final u = pts[i];
          final v = pts[(i + 1) % 4];
          final mx = (u.$1 + v.$1) / 2;
          final my = (u.$2 + v.$2) / 2;
          // বাহুর লম্ব; আকারের কেন্দ্রের উল্টো দিকে।
          var nx = -(v.$2 - u.$2);
          var ny = v.$1 - u.$1;
          if ((mx - cx) * nx + (my - cy) * ny < 0) {
            nx = -nx;
            ny = -ny;
          }
          final len = math.sqrt(nx * nx + ny * ny);
          return len == 0
              ? (mx, my)
              : (mx + nx / len * gap, my + ny / len * gap);
        }(),
    ];
  }

  /// কোণের অক্ষর বসানোর বিন্দু: কোণ থেকে আকারের কেন্দ্রের উল্টো দিকে [gap] দূরে।
  List<(double, double)> letterSpots(double gap) {
    final pts = corners;
    final cx = pts.fold<double>(0, (s, e) => s + e.$1) / 4;
    final cy = pts.fold<double>(0, (s, e) => s + e.$2) / 4;
    return [
      for (final pt in pts)
        () {
          final dx = pt.$1 - cx;
          final dy = pt.$2 - cy;
          final len = math.sqrt(dx * dx + dy * dy);
          return len == 0
              ? pt
              : (pt.$1 + dx / len * gap, pt.$2 + dy / len * gap);
        }(),
    ];
  }
}
