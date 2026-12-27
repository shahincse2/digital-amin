import 'package:digital_amin/features/presentation/screens/partition/services/partition_service.dart';
import 'package:flutter_test/flutter_test.dart';

const _service = PartitionService();

void main() {
  group('বাটোয়ারা', () {
    test('ভাগ মোটের চেয়ে কম হলে বাকি থাকে', () {
      final result = _service.split(
        totalSquareFeet: 2178,
        shareSquareFeet: [871.2, 435.6],
      );
      expect(result.usedSquareFeet, closeTo(1306.8, 1e-9));
      expect(result.remainingSquareFeet, closeTo(871.2, 1e-9));
      expect(result.isBalanced, isFalse);
      expect(result.isOver, isFalse);
      expect(result.shares[0].lengthFeet, isNull);
    });

    test('ঠিক মিলে গেলে isBalanced', () {
      final result = _service.split(
        totalSquareFeet: 2178,
        shareSquareFeet: [1089, 1089],
      );
      expect(result.isBalanced, isTrue);
    });

    test('ভাগিদার তিনজনে সমান ভাগ করলেও ভাসমান বিন্দুর ভুলে "বেশি" বলে না', () {
      const third = 2178 / 3;
      final result = _service.split(
        totalSquareFeet: 2178,
        shareSquareFeet: [third, third, third],
      );
      expect(result.isBalanced, isTrue);
      expect(result.isOver, isFalse);
    });

    test('ভাগ বেশি হলে isOver ও ঋণাত্মক বাকি', () {
      final result = _service.split(
        totalSquareFeet: 1000,
        shareSquareFeet: [600, 600],
      );
      expect(result.isOver, isTrue);
      expect(result.remainingSquareFeet, closeTo(-200, 1e-9));
    });

    test('প্রস্থ দিলে লম্বা ও পিলারের জায়গা পরপর বসে', () {
      final result = _service.split(
        totalSquareFeet: 2176,
        shareSquareFeet: [1088, 544, 544],
        widthFeet: 32,
      );
      final lengths = [for (final s in result.shares) s.lengthFeet];
      expect(lengths, [34, 17, 17]);
      expect(result.shares[0].startFeet, 0);
      expect(result.shares[1].startFeet, 34);
      expect(result.shares[2].endFeet, 68);
      expect(result.isBalanced, isTrue);
    });

    test('ভুল ইনপুটে ArgumentError', () {
      expect(
        () => _service.split(totalSquareFeet: 0, shareSquareFeet: [1]),
        throwsArgumentError,
      );
      expect(
        () => _service.split(totalSquareFeet: 10, shareSquareFeet: [-1]),
        throwsArgumentError,
      );
      expect(
        () => _service.split(
          totalSquareFeet: 10,
          shareSquareFeet: [1],
          widthFeet: 0,
        ),
        throwsArgumentError,
      );
      expect(
        () => _service.split(totalSquareFeet: double.nan, shareSquareFeet: [1]),
        throwsArgumentError,
      );
    });
  });
}
