import 'package:digital_amin/features/presentation/screens/partition/services/partition_layout.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('ওজনের যোগফল ১', () {
    final w = PartitionLayout.weights([1088, 544, 540, 4]);
    expect(w.fold<double>(0, (a, b) => a + b), closeTo(1, 1e-12));
  });

  test('খুব ছোট ভাগও যথেষ্ট বড় থাকে, বড়টা তবু বড়', () {
    final w = PartitionLayout.weights([1088, 544, 540, 4]);
    expect(w[3], greaterThan(0.1));
    expect(w[0], greaterThan(w[1]));
    expect(w[1], greaterThan(w[3]));
  });

  test('সব শূন্য বা ফাঁকা হলে সমান বা ফাঁকা', () {
    expect(PartitionLayout.weights([]), isEmpty);
    expect(PartitionLayout.weights([0, 0]), [0.5, 0.5]);
  });

  group('captionSlot', () {
    test('সবচেয়ে চওড়া ফাঁকা জায়গা দেয়', () {
      final xs = [0.0, 300.0, 400.0, 500.0];
      final rows = PartitionLayout.markRows(xs, minGap: 46);
      final slot = PartitionLayout.captionSlot(
        xs,
        rows,
        edge: 40,
        half: 30,
        minWidth: 150,
      );

      expect(slot, isNotNull);
      // ০–৩০০-এর মাঝের ফাঁকা অংশ: ৪০ থেকে ২৭০।
      expect(slot!.left, closeTo(44, 0.001));
      expect(slot.width, closeTo(222, 0.001));
    });

    test('জায়গা কম হলে null', () {
      final xs = [0.0, 60.0, 120.0, 180.0];
      final rows = PartitionLayout.markRows(xs, minGap: 46);

      expect(
        PartitionLayout.captionSlot(
          xs,
          rows,
          edge: 40,
          half: 30,
          minWidth: 150,
        ),
        isNull,
      );
    });
  });

  group('taperMarkRows', () {
    test('দূরে দূরে থাকলে সব উপরের সারিতে', () {
      expect(PartitionLayout.taperMarkRows([0, 100, 200, 300], minGap: 60), [
        0,
        0,
        0,
        0,
      ]);
    });

    test(
      'কাছাকাছি সংখ্যা আলাদা সারিতে; একই সারির দুটো কখনো minGap-এর কাছে নয়',
      () {
        final xs = <double>[0, 40, 70, 100, 130, 160, 400];
        final rows = PartitionLayout.taperMarkRows(xs, minGap: 60);

        for (var i = 0; i < xs.length; i++) {
          for (var k = 0; k < i; k++) {
            if (rows[i] == rows[k]) {
              expect(xs[i] - xs[k], greaterThanOrEqualTo(60));
            }
          }
        }
        expect(rows.reduce((a, b) => a > b ? a : b), lessThan(3));
      },
    );
  });
}
