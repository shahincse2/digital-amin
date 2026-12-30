import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/features/presentation/screens/amin_profile/models/amin_profile.dart';
import 'package:digital_amin/features/presentation/screens/converter/models/land_unit.dart';
import 'package:digital_amin/features/presentation/screens/converter/services/land_converter_service.dart';
import 'package:digital_amin/features/presentation/screens/partition/data/partition_json.dart';
import 'package:digital_amin/features/presentation/screens/partition/models/partition_record.dart';
import 'package:digital_amin/features/presentation/screens/partition/models/partition_shape.dart';
import 'package:digital_amin/features/presentation/screens/partition/models/partition_side.dart';
import 'package:digital_amin/features/presentation/screens/partition/services/partition_report_builder.dart';
import 'package:digital_amin/features/presentation/screens/partition/services/partition_service.dart';
import 'package:digital_amin/features/presentation/screens/partition/services/taper_geometry.dart';
import 'package:flutter_test/flutter_test.dart';

const _service = PartitionService();

void main() {
  group('ট্রাপিজিয়াম', () {
    test('দুই বাহুকেই একই অনুপাতে কাটে; টুকরোর মাপের যোগফল বাহুর সমান', () {
      final result = _service.splitTapered(
        totalSquareFeet: 2176,
        shareSquareFeet: [1088, 544, 544],
        sideAFeet: 34,
        sideBFeet: 30,
      );

      expect(result.shape, PartitionShape.trapezoid);
      expect(result.isBalanced, isTrue);
      final first = result.shares.first;
      expect(first.lengthFeet, closeTo(17, 1e-9));
      expect(first.lengthBFeet, closeTo(15, 1e-9));
      expect(first.startFeet, 0);
      expect(first.endBFeet, closeTo(15, 1e-9));
      final sumA = result.shares.fold<double>(0, (s, e) => s + e.lengthFeet!);
      final sumB = result.shares.fold<double>(0, (s, e) => s + e.lengthBFeet!);
      expect(sumA, closeTo(34, 1e-9));
      expect(sumB, closeTo(30, 1e-9));
    });

    test('কম ভাগ দিলে বাকি থাকে, ভাগ বেশি হলে isOver', () {
      final less = _service.splitTapered(
        totalSquareFeet: 1000,
        shareSquareFeet: [250],
        sideAFeet: 20,
        sideBFeet: 40,
      );
      expect(less.remainingSquareFeet, closeTo(750, 1e-9));
      expect(less.shares.single.endFraction, closeTo(0.25, 1e-12));

      final over = _service.splitTapered(
        totalSquareFeet: 1000,
        shareSquareFeet: [700, 500],
        sideAFeet: 20,
        sideBFeet: 40,
      );
      expect(over.isOver, isTrue);
    });
  });

  group('ত্রিভুজ', () {
    test('শুধু ভূমি কাটা পড়ে; ১ম বাহুর মাপ থাকে না', () {
      final result = _service.splitTapered(
        totalSquareFeet: 900,
        shareSquareFeet: [300, 300],
        sideBFeet: 30,
      );

      expect(result.shape, PartitionShape.triangle);
      expect(result.sideAFeet, isNull);
      expect(result.shares.first.lengthFeet, isNull);
      expect(result.shares.first.lengthBFeet, closeTo(10, 1e-9));
      expect(result.shares.last.endBFeet, closeTo(20, 1e-9));
    });

    test('অবৈধ মাপে ArgumentError', () {
      expect(
        () => _service.splitTapered(
          totalSquareFeet: 900,
          shareSquareFeet: [300],
          sideBFeet: 0,
        ),
        throwsArgumentError,
      );
    });
  });

  group('TaperGeometry', () {
    test('বড় বাহু প্রস্থ জুড়ে, ছোটটা মাঝে বসে; সীমা ০ থেকে ১', () {
      final g = TaperGeometry.of(
        topLength: 20,
        bottomLength: 40,
        weights: [1, 1],
        width: 400,
        padding: 20,
      );

      expect(g.bottomPx, closeTo(360, 1e-9));
      expect(g.topPx, closeTo(180, 1e-9));
      expect(g.bottomX(0), closeTo(20, 1e-9));
      expect(g.bottomX(2), closeTo(380, 1e-9));
      expect(g.topX(0), closeTo(110, 1e-9));
      expect(g.fractions, [0, 0.5, 1]);
      expect(g.cellWidth(0), closeTo((90 + 180) / 2, 1e-9));
    });

    test('ত্রিভুজে উপরের সব বিন্দু এক জায়গায়', () {
      final g = TaperGeometry.of(
        topLength: 0,
        bottomLength: 30,
        weights: [1, 2],
        width: 300,
      );

      expect(g.topX(0), g.topX(2));
      expect(g.topX(0), closeTo(150, 1e-9));
    });
  });

  group('সেভ করা রেকর্ড', () {
    test('আকার ও বাহুর মাপ JSON-এ লিখে পড়লে ফেরে', () {
      final record = PartitionRecord(
        id: 'a',
        createdAt: DateTime.utc(2026, 12, 29),
        totalValue: 5,
        totalUnit: LandUnit.shotok,
        side: PartitionSide.width,
        shares: const [PartitionShareInput(2, LandUnit.shotok)],
        shape: PartitionShape.trapezoid,
        sideAFeet: 34,
        sideBFeet: 30,
      );

      final back = partitionFromJson(partitionToJson(record));
      expect(back.shape, PartitionShape.trapezoid);
      expect(back.sideAFeet, 34);
      expect(back.sideBFeet, 30);
    });

    test('পুরোনো রেকর্ডে shape না থাকলে আয়তক্ষেত্র', () {
      final json = partitionToJson(
        PartitionRecord(
          id: 'a',
          createdAt: DateTime.utc(2026, 12, 29),
          totalValue: 5,
          totalUnit: LandUnit.shotok,
          side: PartitionSide.width,
          shares: const [PartitionShareInput(2, LandUnit.shotok)],
        ),
      )..remove('shape');

      final back = partitionFromJson(json);
      expect(back.shape, PartitionShape.rectangle);
      expect(back.sideAFeet, isNull);
    });
  });

  group('রিপোর্ট', () {
    test('প্রতি ভাগে দুই বাহুর লাইন থাকে; ছবি ট্রাপিজিয়াম আকারের', () {
      final result = _service.splitTapered(
        totalSquareFeet: 2176,
        shareSquareFeet: [1088, 544],
        sideAFeet: 34,
        sideBFeet: 30,
      );

      final report = PartitionReportBuilder.build(
        profile: const AminProfile(),
        now: DateTime(2026, 12, 29),
        result: result,
        converter: const LandConverterService(),
        side: PartitionSide.width,
      );

      final lines = report.sections.first.rows.first.value.split('\n');
      // ফোকাস লাইন + ১ম বাহু + ২য় বাহু + অন্য একক
      expect(lines, hasLength(4));
      expect(lines[1], contains(appL10n.partitionTaperSideFirst));
      expect(lines[2], contains(appL10n.partitionTaperSideSecond));

      final taper = report.drawing!.taper!;
      expect(taper.topLength, 34);
      expect(taper.bottomLength, 30);
      expect(taper.topMarks, hasLength(4)); // ২ ভাগ + বাকি + ১
      expect(taper.bottomMarks, hasLength(4));
      expect(report.drawing!.cells, hasLength(3));
    });

    test('ত্রিভুজে ভূমির লাইনই থাকে, উপরের বাহু ও তার সংখ্যা থাকে না', () {
      final result = _service.splitTapered(
        totalSquareFeet: 900,
        shareSquareFeet: [300, 300],
        sideBFeet: 30,
      );

      final report = PartitionReportBuilder.build(
        profile: const AminProfile(),
        now: DateTime(2026, 12, 29),
        result: result,
        converter: const LandConverterService(),
        side: PartitionSide.width,
      );

      final lines = report.sections.first.rows.first.value.split('\n');
      expect(lines, hasLength(3)); // ফোকাস + ভূমি + অন্য একক
      expect(lines[1], contains(appL10n.partitionTaperBase));
      final taper = report.drawing!.taper!;
      expect(taper.topLength, 0);
      expect(taper.topMarks, isEmpty);
      expect(taper.topLabel, isNull);
    });
  });
}
