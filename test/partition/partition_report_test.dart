import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/features/presentation/screens/amin_profile/models/amin_profile.dart';
import 'package:digital_amin/features/presentation/screens/converter/services/land_converter_service.dart';
import 'package:digital_amin/features/presentation/screens/partition/models/partition_side.dart';
import 'package:digital_amin/features/presentation/screens/partition/services/partition_report_builder.dart';
import 'package:digital_amin/features/presentation/screens/partition/services/partition_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const converter = LandConverterService();
  final now = DateTime(2026, 12, 28);

  test('রিপোর্টে প্রতি ভাগ ও বাকি ঘর থাকে; মাপ দিলে পিলারের জায়গা আসে', () {
    const service = PartitionService();
    final result = service.split(
      totalSquareFeet: 2178,
      shareSquareFeet: [871.2, 435.6],
      widthFeet: 33,
    );

    final report = PartitionReportBuilder.build(
      profile: const AminProfile(),
      now: now,
      result: result,
      converter: converter,
      side: PartitionSide.width,
    );

    final rows = report.sections.first.rows;
    expect(rows, hasLength(3)); // দুই ভাগ + বাকি
    expect(rows.last.label, appL10n.partitionRemainingTitle);
    expect(rows.first.value, contains('\n')); // দ্বিতীয় লাইনে মাপ ও পিলার
    expect(report.title, appL10n.partitionTitle);
    expect(report.highlights, hasLength(3));
    expect(report.letterhead, isNull);
  });

  test('মাপ না দিলে শুধু পরিমাণ; ভাগ বেশি হলে "বেশি" লেবেল', () {
    const service = PartitionService();
    final result = service.split(
      totalSquareFeet: 1000,
      shareSquareFeet: [800, 600],
    );

    final report = PartitionReportBuilder.build(
      profile: const AminProfile(),
      now: now,
      result: result,
      converter: converter,
      side: PartitionSide.width,
    );
    // মাপ না দিলে পিলারের লাইন নেই: শুধু ফোকাস এককের লাইন ও অন্য এককের লাইন।
    expect(report.sections.first.rows.first.value.split('\n'), hasLength(2));
    expect(report.highlights.last.label, appL10n.partitionOverTitle);
  });

  test('ছবিতে প্রতি ঘর থাকে; মাপ দিলে কাটার মাপ ও পিলারের দূরত্ব আসে', () {
    const service = PartitionService();
    final result = service.split(
      totalSquareFeet: 2178,
      shareSquareFeet: [871.2, 435.6],
      widthFeet: 33,
    );

    final drawing = PartitionReportBuilder.build(
      profile: const AminProfile(),
      now: now,
      result: result,
      converter: converter,
      side: PartitionSide.width,
    ).drawing!;

    expect(drawing.isHorizontal, isTrue);
    expect(drawing.cells, hasLength(3)); // দুই ভাগ + বাকি
    expect(drawing.cells.last.isRemaining, isTrue);
    expect(drawing.cells.first.cutLabel, isNotNull);
    expect(drawing.marks, hasLength(4)); // ঘর + ১
    final weightSum = drawing.cells.fold<double>(0, (a, c) => a + c.weight);
    expect(weightSum, closeTo(1, 1e-9));
  });

  test('মাপ না দিলে ছবিতে পিলারের দূরত্ব থাকে না', () {
    final result = const PartitionService().split(
      totalSquareFeet: 1000,
      shareSquareFeet: [400, 300],
    );

    final drawing = PartitionReportBuilder.build(
      profile: const AminProfile(),
      now: now,
      result: result,
      converter: converter,
      side: PartitionSide.length,
    ).drawing!;

    expect(drawing.isHorizontal, isFalse);
    expect(drawing.marks, isEmpty);
    expect(drawing.cells.first.cutLabel, isNull);
  });
}
