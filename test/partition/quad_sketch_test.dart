import 'package:digital_amin/features/presentation/screens/partition/services/quad_geometry.dart';
import 'package:digital_amin/features/presentation/screens/partition/services/quad_sketch.dart';
import 'package:flutter_test/flutter_test.dart';

QuadGeometry _geometry() =>
    QuadGeometry.of(ab: 68, bc: 58.7, cd: 68, da: 70, diagonal: 93.11);

void main() {
  test('চার বাহুর মাপ জ্যামিতি থেকে ফেরে', () {
    final g = _geometry();

    expect(g.ab, 68);
    expect(g.bc, closeTo(58.7, 1e-6));
    expect(g.dc, 68);
    expect(g.da, closeTo(70, 1e-6));
  });

  test(
    'ছবি আসল আকারে আঁকা: আয়তক্ষেত্রের মতো সোজা নয়, সব বিন্দু ছবির ভেতরে',
    () {
      final sketch = QuadSketch.of(
        geometry: _geometry(),
        boundaries: const [0, 0.25, 1],
        width: 300,
        maxHeight: 240,
      );

      // ক উপরে বাঁয়ে, খ উপরে ডানে; গ ও ঘ নিচে।
      expect(sketch.a.$2, closeTo(sketch.b.$2, 1e-9));
      expect(sketch.c.$2, greaterThan(sketch.a.$2));
      expect(sketch.d.$2, greaterThan(sketch.a.$2));
      // ঘ–ক আর খ–গ বাহু খাড়া নয়: ঘ ও ক-এর x আলাদা, গ ও খ-এর x আলাদা।
      expect((sketch.d.$1 - sketch.a.$1).abs(), greaterThan(1));
      expect((sketch.c.$1 - sketch.b.$1).abs(), greaterThan(1));

      for (final p in sketch.corners) {
        expect(p.$1, inInclusiveRange(0, 300));
        expect(p.$2, inInclusiveRange(0, sketch.height));
      }
      expect(sketch.height, lessThanOrEqualTo(240 + 1e-9));
    },
  );

  test('ঘরের সীমা ক–খ ও ঘ–গ বাহু ধরে চলে এবং ১ ছাড়ালে ১-এ থামে', () {
    final sketch = QuadSketch.of(
      geometry: _geometry(),
      boundaries: const [0, 0.5, 1.4],
      width: 300,
      maxHeight: 240,
    );

    expect(sketch.boundaries.last, 1);
    expect(sketch.cellCount, 2);
    expect(sketch.p(0), sketch.a);
    expect(sketch.q(0), sketch.d);
    expect(sketch.p(2).$1, closeTo(sketch.b.$1, 1e-9));
    expect(sketch.q(2).$1, closeTo(sketch.c.$1, 1e-9));
    expect(sketch.cellWidth(0), greaterThan(0));
  });

  test('ঘোরানো হলে ভাগ ক–খ বাহু থেকে শুরু, আকার একই জায়গায় থাকে', () {
    final plain = QuadSketch.of(
      geometry: _geometry(),
      boundaries: const [0, 1],
      width: 300,
      maxHeight: 240,
    );
    final rotated = QuadSketch.of(
      geometry: _geometry(),
      boundaries: const [0, 0.5, 1],
      width: 300,
      maxHeight: 240,
      rotated: true,
    );

    // কোণ একই জায়গায়।
    expect(rotated.a, plain.a);
    expect(rotated.c, plain.c);
    // শুরুর রেখা = ক–খ বাহু, শেষের রেখা = ঘ–গ বাহু।
    expect(rotated.p(0).$1, closeTo(rotated.b.$1, 1e-9));
    expect(rotated.q(0).$1, closeTo(rotated.a.$1, 1e-9));
    expect(rotated.p(2).$1, closeTo(rotated.c.$1, 1e-9));
    expect(rotated.q(2).$1, closeTo(rotated.d.$1, 1e-9));
  });

  test('বাহুর নামের বিন্দু আকারের বাইরে পড়ে', () {
    final sketch = QuadSketch.of(
      geometry: _geometry(),
      boundaries: const [0, 1],
      width: 300,
      maxHeight: 240,
      padding: 40,
    );
    final spots = sketch.sideSpots(20);

    // ক–খ উপরে: বাহুর ওপরে; গ–ঘ নিচে: নিচে।
    expect(spots[0].$2, lessThan(sketch.a.$2));
    expect(spots[2].$2, greaterThan(sketch.d.$2));
    // খ–গ ডানে, ঘ–ক বাঁয়ে।
    expect(spots[1].$1, greaterThan((sketch.b.$1 + sketch.c.$1) / 2));
    expect(spots[3].$1, lessThan((sketch.d.$1 + sketch.a.$1) / 2));
  });
}
