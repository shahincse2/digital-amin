import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_value.dart';
import 'package:digital_amin/features/presentation/screens/calculator/utils/measurement_entry_text.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MeasurementEntryText.describe', () {
    test('গুনিয়া: শুধু গুনিয়া', () {
      const value = MeasurementValue(primary: 6.8);
      expect(
        MeasurementEntryText.describe(value, MeasurementMethod.guniya),
        '6.8 লিংক'.localized,
      );
    });

    test('গুনিয়া: লিংক ও ইঞ্চি', () {
      const value = MeasurementValue(primary: 2.6, inch: 5);
      expect(
        MeasurementEntryText.describe(value, MeasurementMethod.guniya),
        '2.6 লিংক 5 ইঞ্চি'.localized,
      );
      expect(
        MeasurementEntryText.asFeetAndInch(value, MeasurementMethod.guniya),
        '26 ফুট 5 ইঞ্চি'.localized,
      );
    });

    test('নল ও ফুট', () {
      const nol = MeasurementValue(primary: 3, secondary: 2);
      expect(
        MeasurementEntryText.describe(nol, MeasurementMethod.nol),
        '3 নল 2 হাত'.localized,
      );
      const feet = MeasurementValue(primary: 68, secondary: 6);
      expect(
        MeasurementEntryText.describe(feet, MeasurementMethod.feet),
        '68 ফুট 6 ইঞ্চি'.localized,
      );
    });
  });

  group('MeasurementEntryText.asFeetAndInch', () {
    test('৬.৮ গুনিয়া = ৬৮ ফুট', () {
      const value = MeasurementValue(primary: 6.8);
      expect(
        MeasurementEntryText.asFeetAndInch(value, MeasurementMethod.guniya),
        '68 ফুট 0 ইঞ্চি'.localized,
      );
    });

    test('২ নল ১ হাত = ১৩ ফুট ৬ ইঞ্চি', () {
      const value = MeasurementValue(primary: 2, secondary: 1);
      expect(
        MeasurementEntryText.asFeetAndInch(value, MeasurementMethod.nol),
        '13 ফুট 6 ইঞ্চি'.localized,
      );
    });
  });
}
