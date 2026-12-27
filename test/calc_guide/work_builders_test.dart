import 'package:digital_amin/core/constants/land_unit_system.dart';
import 'package:digital_amin/core/l10n/app_language.dart';
import 'package:digital_amin/core/utils/decimal_text.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/features/presentation/screens/calc_guide/models/work_step.dart';
import 'package:digital_amin/features/presentation/screens/calc_guide/services/convert_work.dart';
import 'package:digital_amin/features/presentation/screens/calc_guide/services/length_work.dart';
import 'package:digital_amin/features/presentation/screens/calc_guide/services/price_work.dart';
import 'package:digital_amin/features/presentation/screens/calc_guide/services/shape_work.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_value.dart';
import 'package:digital_amin/features/presentation/screens/converter/models/land_unit.dart';
import 'package:digital_amin/features/presentation/screens/converter/services/land_converter_service.dart';
import 'package:digital_amin/features/presentation/screens/land_price/services/land_price_service.dart';
import 'package:digital_amin/features/presentation/screens/land_price/utils/taka_text.dart';
import 'package:flutter_test/flutter_test.dart';

const _units = LandUnitSystem.standard;

String _all(List<WorkStep> steps) => [
  for (final step in steps) ...[
    step.title,
    ...step.lines.map((line) => line.text),
  ],
].join('\n');

String _results(List<WorkStep> steps) => [
  for (final step in steps)
    for (final line in step.lines)
      if (line.isResult) line.text,
].join('\n');

void main() {
  setUp(() {
    currentLanguage = AppLanguage.english;
    currentDigitStyle = DigitStyle.english;
  });

  tearDown(() {
    currentLanguage = AppLanguage.bangla;
    currentDigitStyle = DigitStyle.bangla;
  });

  group('একক রূপান্তরের খাতা', () {
    test('উত্তর আসল রূপান্তরের সঙ্গে হুবহু মেলে', () {
      final steps = convertWork(
        amount: 10,
        from: LandUnit.katha,
        to: LandUnit.shotok,
        units: _units,
      );
      final real = const LandConverterService()
          .convert(value: 10, fromUnit: LandUnit.katha)
          .firstWhere((r) => r.unit == LandUnit.shotok)
          .value;

      expect(steps, isNotEmpty);
      expect(_results(steps), contains(DecimalText.grouped(real)));
    });

    test('বর্গফুট থেকে বর্গফুটে একটি ধাপ কম', () {
      final same = convertWork(
        amount: 5,
        from: LandUnit.squareFeet,
        to: LandUnit.squareFeet,
        units: _units,
      );
      final other = convertWork(
        amount: 5,
        from: LandUnit.squareFeet,
        to: LandUnit.shotok,
        units: _units,
      );
      expect(same.length, lessThan(other.length));
    });
  });

  group('মাপের খাতা', () {
    test('নলের মাপ ফুটে — মোট মান toFeet-এর সঙ্গে মেলে', () {
      const value = MeasurementValue(primary: 11, secondary: 1, inch: 6);
      final steps = lengthWork(method: MeasurementMethod.nol, value: value);
      final feet = value.toFeet(MeasurementMethod.nol);

      expect(steps, isNotEmpty);
      expect(_all(steps), contains(DecimalText.grouped(feet)));
    });

    test('সব ঘর ফাঁকা হলে খাতা ফাঁকা', () {
      expect(
        lengthWork(
          method: MeasurementMethod.feet,
          value: const MeasurementValue(),
        ),
        isEmpty,
      );
    });
  });

  group('আকৃতির খাতা', () {
    test('আয়তক্ষেত্র ৬৮ × ৩২ = ২,১৭৬ বর্গফুট', () {
      final steps = shapeWork(
        shape: LandShape.rectangle,
        inputs: const [68, 32],
        units: _units,
      );
      expect(_all(steps), contains('2,176'));
    });

    test('৩-৪-৫ ত্রিভুজের ক্ষেত্রফল ৬', () {
      final steps = shapeWork(
        shape: LandShape.triangle,
        inputs: const [3, 4, 5],
        units: _units,
      );
      expect(_all(steps), contains('36'));
      expect(_results(steps), contains('6'));
    });

    test('অসম্ভব ত্রিভুজে FormatException', () {
      expect(
        () => shapeWork(
          shape: LandShape.triangle,
          inputs: const [1, 1, 5],
          units: _units,
        ),
        throwsFormatException,
      );
    });

    test('প্রতিটি আকৃতির মাপের সংখ্যা', () {
      expect(guideShapeInputCount(LandShape.rectangle), 2);
      expect(guideShapeInputCount(LandShape.triangle), 3);
      expect(guideShapeInputCount(LandShape.circle), 1);
    });
  });

  group('মূল্যের খাতা', () {
    test('মোট মূল্য আসল হিসাবের সঙ্গে হুবহু মেলে', () {
      final steps = priceWork(
        price: 500000,
        priceUnit: LandUnit.shotok,
        amount: 10,
        amountUnit: LandUnit.katha,
        units: _units,
      );
      final real = const LandPriceService().calculate(
        price: 500000,
        priceUnit: LandUnit.shotok,
        amount: 10,
        amountUnit: LandUnit.katha,
      );

      expect(_all(steps), contains(TakaText.format(real.total)));
    });
  });
}
