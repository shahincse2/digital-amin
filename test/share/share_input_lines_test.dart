import 'package:digital_amin/core/l10n/app_language.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape_measurement.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/calculator/utils/measurement_group_factory.dart';
import 'package:digital_amin/features/presentation/screens/calculator/utils/share_input_lines.dart';
import 'package:flutter_test/flutter_test.dart';

LandShapeMeasurement _part(
  LandShape shape,
  List<String> values, {
  int? triangles,
}) {
  final groups = MeasurementGroupFactory.create(
    shape,
    polygonTriangles: triangles ?? 1,
  );
  for (var i = 0; i < values.length; i++) {
    groups[i].inputs.first.primaryController.text = values[i];
  }
  addTearDown(() {
    for (final group in groups) {
      group.dispose();
    }
  });
  return LandShapeMeasurement(shape: shape, groups: groups);
}

void main() {
  setUp(() {
    currentLanguage = AppLanguage.english;
    currentDigitStyle = DigitStyle.english;
  });
  tearDown(() {
    currentLanguage = AppLanguage.bangla;
    currentDigitStyle = DigitStyle.bangla;
  });

  test('আয়তক্ষেত্র: দৈর্ঘ্য ও প্রস্থের লাইন', () {
    final lines = ShareInputLines.forPart(
      _part(LandShape.rectangle, ['68', '37']),
      MeasurementMethod.feet,
    );

    expect(lines, hasLength(1));
    expect(lines.single, ['Length: 68 ft 0 in', 'Width: 37 ft 0 in']);
  });

  test('গুনিয়া: যা দিয়েছেন তা আর ফুট-ইঞ্চি দুটোই থাকে', () {
    final lines = ShareInputLines.forPart(
      _part(LandShape.square, ['6.8']),
      MeasurementMethod.guniya,
    );

    expect(lines.single.single, contains('→'));
    expect(lines.single.single, contains('68 ft 0 in'));
  });

  test('বহুভুজ: প্রতি ত্রিভুজের আলাদা ভাগ', () {
    final lines = ShareInputLines.forPart(
      _part(LandShape.polygon, ['3', '4', '5', '6', '8', '10'], triangles: 2),
      MeasurementMethod.feet,
    );

    expect(lines, hasLength(2));
    expect(lines[1].first, 'Side 1: 6 ft 0 in');
  });

  test('ফাঁকা ঘর বাদ যায়', () {
    final lines = ShareInputLines.forPart(
      _part(LandShape.rectangle, ['68']),
      MeasurementMethod.feet,
    );

    expect(lines.single, ['Length: 68 ft 0 in']);
  });
}
