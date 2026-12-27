import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape_measurement.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/calculator/services/land_calculation_service.dart';
import 'package:digital_amin/features/presentation/screens/calculator/utils/area_auto_fill.dart';
import 'package:digital_amin/features/presentation/screens/calculator/utils/fill_outcome.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/measurement_builders.dart';

String _text(LandShapeMeasurement part, int group) =>
    part.groups[group].inputs.first.primaryController.text;

String _inches(LandShapeMeasurement part, int group) =>
    part.groups[group].inputs.first.secondaryController.text;

void _apply(
  AreaAutoFill fill,
  List<LandShapeMeasurement> parts, {
  required double? target,
  MeasurementMethod method = MeasurementMethod.feet,
}) {
  fill.apply(
    parts: parts,
    method: method,
    service: const LandCalculationService(),
    targetSquareFeet: target,
  );
}

void main() {
  const fiveShotok = 5 * 435.6;

  setUp(() {
    currentDigitStyle = DigitStyle.english;
    addTearDown(() => currentDigitStyle = DigitStyle.bangla);
  });

  test('৫ শতক, দৈর্ঘ্য ৬৮ ফুট → প্রস্থ ৩২ ফুট ০.৩৫৩ ইঞ্চি বসে', () {
    final part = shape(LandShape.rectangle, ['68', '']);

    _apply(AreaAutoFill(), [part], target: fiveShotok);

    expect(_text(part, 1), '32');
    expect(_inches(part, 1), '0.353');
    expect(_text(part, 0), '68');
  });

  test('দৈর্ঘ্য বদলালে অ্যাপের ভরা প্রস্থ আবার হিসাব হয়', () {
    final fill = AreaAutoFill();
    final part = shape(LandShape.rectangle, ['68', '']);
    _apply(fill, [part], target: fiveShotok);

    part.groups[0].inputs.first.primaryController.text = '34';
    _apply(fill, [part], target: fiveShotok);

    expect(_text(part, 1), '64');
    expect(_inches(part, 1), '0.706');
  });

  test('ইউজার ভরা ঘর বদলালে অ্যাপ আর তাতে হাত দেয় না', () {
    final fill = AreaAutoFill();
    final part = shape(LandShape.rectangle, ['68', '']);
    _apply(fill, [part], target: fiveShotok);

    part.groups[1].inputs.first.primaryController.text = '30';
    _apply(fill, [part], target: fiveShotok);
    part.groups[0].inputs.first.primaryController.text = '40';
    _apply(fill, [part], target: fiveShotok);

    expect(_text(part, 1), '30');
  });

  test('জানা মাপ মুছলে অ্যাপের ভরা ঘরও মুছে যায়', () {
    final fill = AreaAutoFill();
    final part = shape(LandShape.rectangle, ['68', '']);
    _apply(fill, [part], target: fiveShotok);

    part.groups[0].inputs.first.primaryController.clear();
    _apply(fill, [part], target: fiveShotok);

    expect(_text(part, 1), '');
    expect(_inches(part, 1), '');
  });

  test('মোট জমি মুছলে (null) ভরা ঘর মুছে যায়', () {
    final fill = AreaAutoFill();
    final part = shape(LandShape.rectangle, ['68', '']);
    _apply(fill, [part], target: fiveShotok);

    _apply(fill, [part], target: null);

    expect(_text(part, 1), '');
    expect(_inches(part, 1), '');
  });

  test('একাধিক অংশে: বাকি জমি শেষ অংশে বসে', () {
    final first = shape(LandShape.rectangle, ['20', '30']); // 600
    final second = shape(LandShape.rectangle, ['40', '']);

    _apply(AreaAutoFill(), [first, second], target: 1000);

    expect(_text(second, 1), '10'); // (1000 - 600) / 40
    expect(_inches(second, 1), '');
  });

  test('একাধিক অংশে ফাঁকা থাকলে কিছু ভরে না', () {
    final first = shape(LandShape.rectangle, ['20', '']);
    final second = shape(LandShape.rectangle, ['40', '']);

    _apply(AreaAutoFill(), [first, second], target: 1000);

    expect(_text(first, 1), '');
    expect(_text(second, 1), '');
  });

  test('বাকি জমি শূন্য বা ঋণাত্মক হলে কিছু ভরে না', () {
    final first = shape(LandShape.rectangle, ['20', '30']); // 600
    final second = shape(LandShape.rectangle, ['40', '']);

    _apply(AreaAutoFill(), [first, second], target: 500);

    expect(_text(second, 1), '');
  });

  test('বর্গ: কিছু না দিলেও বাহু বসে', () {
    final part = shape(LandShape.square, ['']);

    _apply(AreaAutoFill(), [part], target: 400);

    expect(_text(part, 0), '20');
  });

  test('ফাঁকা নতুন আয়তক্ষেত্রে (দুটোই ফাঁকা) কিছু ভরে না', () {
    final part = shape(LandShape.rectangle, ['', '']);

    _apply(AreaAutoFill(), [part], target: 400);

    expect(_text(part, 0), '');
    expect(_text(part, 1), '');
  });

  test('গুনিয়া: ৬.৮ লিংক = ৬৮ ফুট → প্রস্থ ৩.২ লিংক ০.৩৫৩ ইঞ্চি', () {
    final part = shape(LandShape.rectangle, ['6.8', '']);

    _apply(
      AreaAutoFill(),
      [part],
      target: fiveShotok,
      method: MeasurementMethod.guniya,
    );

    expect(_text(part, 1), '3.2');
    expect(part.groups[1].inputs.first.inchController.text, '0.353');
  });

  test('নল: ফল নল + হাত + ইঞ্চিতে ভাঙে', () {
    // ১২৩ ফুট = ২০ নল ৩ ফুট (২ হাত); জানা মাপ ১০ নল = ৬০ ফুট, মোট ৭৩৮০ বর্গফুট।
    final part = shape(LandShape.rectangle, ['10', '']);

    _apply(
      AreaAutoFill(),
      [part],
      target: 60 * 123,
      method: MeasurementMethod.nol,
    );

    expect(_text(part, 1), '20');
    final second = part.groups[1].inputs.first;
    expect(second.secondaryController.text, '2');
    expect(second.inchController.text, '');
  });

  test('ফল বাংলা অঙ্কের স্টাইলে লেখা হয়', () {
    currentDigitStyle = DigitStyle.bangla;
    final part = shape(LandShape.rectangle, ['৬৮', '']);

    _apply(AreaAutoFill(), [part], target: fiveShotok);

    expect(_text(part, 1), '৩২');
    expect(_inches(part, 1), '০.৩৫৩');
  });

  test('বহুভুজে কিছু ভরে না', () {
    final part = shape(LandShape.polygon, ['', '3', '4']);

    _apply(AreaAutoFill(), [part], target: 400);

    expect(_text(part, 0), '');
  });

  group('৪ বাহু + কর্ণ ও মেলে না বার্তা', () {
    FillOutcome run(LandShapeMeasurement part) {
      return AreaAutoFill().apply(
        parts: [part],
        method: MeasurementMethod.feet,
        service: const LandCalculationService(),
        targetSquareFeet: fiveShotok,
      );
    }

    test(
      'পশ্চিম ৩১ হলে কর্ণ বসে (সর্বোচ্চ ≈ ২২০৯, ৩১ বর্গফুট বেশি বলে সতর্কতাসহ)',
      () {
        final part = shape(LandShape.rectangle, ['68', '34', '68', '31', '']);
        final outcome = run(part);
        expect(outcome.status, FillStatus.skewed);
        expect(_text(part, 4), isNotEmpty);
      },
    );

    test(
      'পশ্চিম ৩০ হলে সর্বোচ্চ ≈ ২১৭৫: tooLarge, তবু সবচেয়ে কাছের কর্ণ বসে',
      () {
        final part = shape(LandShape.rectangle, ['68', '34', '68', '30', '']);
        final outcome = run(part);
        expect(outcome.status, FillStatus.tooLarge);
        expect(outcome.limitSquareFeet, closeTo(2175.1, 0.5));
        expect(outcome.targetSquareFeet, closeTo(fiveShotok, 0.01));
        expect(_text(part, 4), isNotEmpty);
      },
    );

    test('বাহু মোট জমির চেয়ে অনেক বড় হলে কর্ণ বসে, সাথে skewed সতর্কতা', () {
      // ৬৮, ৩৪, ৬৮, ৪৫: সর্বোচ্চ ≈ ২৬৭৭, ৫ শতক = ২১৭৮ (১২৩%, ১১০% এর বেশি)।
      final part = shape(LandShape.rectangle, ['68', '34', '68', '45', '']);
      final outcome = AreaAutoFill().apply(
        parts: [part],
        method: MeasurementMethod.feet,
        service: const LandCalculationService(),
        targetSquareFeet: fiveShotok,
      );
      expect(outcome.status, FillStatus.skewed);
      expect(outcome.limitSquareFeet, greaterThan(2600));
      expect(_text(part, 4), isNotEmpty);
    });

    test('সর্বোচ্চ জমির চেয়ে ১০ বর্গফুটের বেশি হলে সতর্কতা, পার্থক্যসহ', () {
      // ৬৮, ৩৪, ৬৮, ৩৩ → সর্বোচ্চ ≈ ২২৭৮, ৫ শতক = ২১৭৮ (১০০ বর্গফুট বেশি)।
      final part = shape(LandShape.rectangle, ['68', '34', '68', '33', '']);
      final outcome = AreaAutoFill().apply(
        parts: [part],
        method: MeasurementMethod.feet,
        service: const LandCalculationService(),
        targetSquareFeet: fiveShotok,
      );
      expect(outcome.status, FillStatus.skewed);
      expect(outcome.limitSquareFeet, closeTo(2278, 1));
      expect(outcome.targetSquareFeet, closeTo(fiveShotok, 0.01));
      expect(_text(part, 4), isNotEmpty);
    });

    test('ঠিক আয়তক্ষেত্র হলে সতর্কতা নেই', () {
      final part = shape(LandShape.rectangle, ['68', '34', '68', '34', '']);
      final outcome = AreaAutoFill().apply(
        parts: [part],
        method: MeasurementMethod.feet,
        service: const LandCalculationService(),
        targetSquareFeet: 68 * 34.0,
      );
      expect(outcome.status, FillStatus.filled);
    });

    test('বাহু দিয়ে এত ছোট জমি হয় না: সর্বনিম্ন মানসহ tooSmall', () {
      final part = shape(LandShape.rectangle, ['68', '34', '68', '31', '']);
      final outcome = AreaAutoFill().apply(
        parts: [part],
        method: MeasurementMethod.feet,
        service: const LandCalculationService(),
        targetSquareFeet: 300,
      );
      expect(outcome.status, FillStatus.tooSmall);
      expect(outcome.limitSquareFeet, closeTo(346.8, 1));
      expect(_text(part, 4), isEmpty);
    });

    test('মাপ কম থাকলে (অপেক্ষা) কিছু বলে না', () {
      final part = shape(LandShape.rectangle, ['68', '', '', '', '']);
      expect(run(part).status, FillStatus.idle);
    });
  });
}
