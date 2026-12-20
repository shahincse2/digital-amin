import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'dart:math' as math;

import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/calculator/services/land_calculation_service.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/measurement_builders.dart';

const _service = LandCalculationService();

double _area(
  LandShape kind,
  List<String> values, [
  MeasurementMethod method = MeasurementMethod.feet,
]) {
  return _service.calculateShapeArea(
    measurement: shape(kind, values),
    method: method,
  );
}

void main() {
  group('আকৃতিভেদে ক্ষেত্রফল (বর্গফুট)', () {
    test('আয়তক্ষেত্র ১০০ × ৫০ = ৫০০০', () {
      expect(_area(LandShape.rectangle, ['100', '50']), 5000);
    });

    test('বর্গক্ষেত্র ২০ → ৪০০', () {
      expect(_area(LandShape.square, ['20']), 400);
    });

    test('ত্রিভুজ: ভূমি ১০, উচ্চতা ৬ → ৩০', () {
      expect(_area(LandShape.triangle, ['10', '6']), 30);
    });

    test('ত্রিভুজ: ৩-৪-৫ বাহু (হেরন) → ৬', () {
      expect(_area(LandShape.triangle, ['3', '4', '5']), closeTo(6, 1e-9));
    });

    test('ট্রাপিজিয়াম (১০+২০) × ৪ ÷ ২ = ৬০', () {
      expect(_area(LandShape.trapezium, ['10', '20', '4']), 60);
    });

    test('বৃত্ত: ব্যাসার্ধ ১০ → π × ১০০', () {
      expect(_area(LandShape.circle, ['10']), closeTo(math.pi * 100, 1e-9));
    });

    test('৪ আইল + কর্ণ: ৩০ × ৪০ (কর্ণ ৫০) → ১২০০', () {
      final area = _service.calculateShapeArea(
        measurement: shape(LandShape.rectangle, ['30', '40', '30', '40', '50']),
        method: MeasurementMethod.feet,
      );
      expect(area, closeTo(1200, 1e-9));
    });
  });

  group('মাপের মাধ্যম', () {
    test('নল: ১০ নল × ৫ নল = ৬০ ফুট × ৩০ ফুট = ১৮০০', () {
      expect(
        _area(LandShape.rectangle, ['10', '5'], MeasurementMethod.nol),
        1800,
      );
    });

    test('গুনিয়া: ২ গুনিয়া × ১ গুনিয়া = ২০ ফুট × ১০ ফুট = ২০০', () {
      expect(
        _area(LandShape.rectangle, ['2', '1'], MeasurementMethod.guniya),
        200,
      );
    });

    test('বাংলা অঙ্কে লেখা মাপ', () {
      expect(_area(LandShape.rectangle, ['১০০', '৫০']), 5000);
    });
  });

  group('ফলাফল (শতক, কাঠা, বিঘা)', () {
    test('৭২০ বর্গফুট = ঠিক ১ কাঠা', () {
      final result = _service.calculateAll(
        method: MeasurementMethod.feet,
        measurements: [
          shape(LandShape.rectangle, ['36', '20']),
        ],
      );
      expect(result.squareFeet, 720);
      expect(result.katha, closeTo(1, 1e-9));
      expect(result.shotok, closeTo(720 / 435.6, 1e-9));
    });

    test('একাধিক অংশের ক্ষেত্রফল যোগ হয়', () {
      final result = _service.calculateAll(
        method: MeasurementMethod.feet,
        measurements: [
          shape(LandShape.rectangle, ['100', '50']),
          shape(LandShape.square, ['20']),
        ],
      );
      expect(result.squareFeet, 5400);
      expect(result.bigha, closeTo(5400 / 14400, 1e-9));
    });

    test('দৈর্ঘ্য একাধিক হলে গড় ধরা হয়', () {
      final measurement = shape(LandShape.rectangle, ['100', '50']);
      measurement.groups[0].inputs.add(input('110'));
      final area = _service.calculateShapeArea(
        measurement: measurement,
        method: MeasurementMethod.feet,
      );
      expect(area, 5250);
    });
  });

  group('ভুল ইনপুট FormatException দেয়', () {
    test('ফাঁকা মাপ', () {
      expect(() => _area(LandShape.rectangle, ['', '']), throwsFormatException);
    });

    test('অক্ষর দেওয়া মাপ', () {
      expect(() => _area(LandShape.square, ['abc']), throwsFormatException);
    });

    test('ঋণাত্মক মাপ', () {
      expect(() => _area(LandShape.square, ['-5']), throwsFormatException);
    });

    test('অবৈধ ত্রিভুজ (১, ২, ১০)', () {
      expect(
        () => _area(LandShape.triangle, ['1', '2', '10']),
        throwsFormatException,
      );
    });

    test('কোনো অংশ না দিলে', () {
      expect(
        () => _service.calculateAll(
          method: MeasurementMethod.feet,
          measurements: [],
        ),
        throwsFormatException,
      );
    });
  });

  group('অনিয়মিত জমি (ত্রিভুজে ভাগ)', () {
    test('একটি ত্রিভুজ ৩-৪-৫ → ৬', () {
      expect(_area(LandShape.polygon, ['3', '4', '5']), closeTo(6, 1e-9));
    });

    test('দুটি ত্রিভুজ → ক্ষেত্রফল যোগ (৬ + ৬ = ১২)', () {
      final area = _area(LandShape.polygon, ['3', '4', '5', '3', '4', '5']);
      expect(area, closeTo(12, 1e-9));
    });

    test('নল মাধ্যমে: ৩-৪-৫ নল → ৬ × ৩৬ = ২১৬', () {
      final area = _area(LandShape.polygon, [
        '3',
        '4',
        '5',
      ], MeasurementMethod.nol);
      expect(area, closeTo(216, 1e-9));
    });

    test('বাহুর সংখ্যা ৩-এর গুণিতক না হলে FormatException', () {
      for (final count in [1, 2, 4, 5]) {
        expect(
          () => _area(LandShape.polygon, List.filled(count, '10')),
          throwsFormatException,
          reason: '$count টি বাহু',
        );
      }
    });

    test('অবৈধ দ্বিতীয় ত্রিভুজে বার্তায় ত্রিভুজের নম্বর থাকে', () {
      expect(
        () => _area(LandShape.polygon, ['3', '4', '5', '1', '2', '10']),
        throwsA(
          isA<FormatException>().having(
            (error) => error.message,
            'message',
            contains(appL10n.triangleHeading('2'.localized)),
          ),
        ),
      );
    });
  });
}
