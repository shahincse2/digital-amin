import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_value.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MeasurementValue.toFeet', () {
    test('ফুট: ১০ ফুট ৬ ইঞ্চি = ১০.৫', () {
      const value = MeasurementValue(primary: 10, secondary: 6);
      expect(value.toFeet(MeasurementMethod.feet), 10.5);
    });

    test('গুনিয়া (লিংক): ২.৬ লিংক = ২৬ ফুট', () {
      const value = MeasurementValue(primary: 2.6);
      expect(value.toFeet(MeasurementMethod.guniya), 26);
    });

    test('গুনিয়া (লিংক): ২.৬ লিংক + ৬ ইঞ্চি = ২৬.৫ ফুট', () {
      const value = MeasurementValue(primary: 2.6, inch: 6);
      expect(value.toFeet(MeasurementMethod.guniya), 26.5);
    });

    test('নল: ৩ নল + ২ হাত + ৬ ইঞ্চি = ২১.৫', () {
      const value = MeasurementValue(primary: 3, secondary: 2, inch: 6);
      expect(value.toFeet(MeasurementMethod.nol), 21.5);
    });
  });

  test('শূন্য মান isEmpty', () {
    expect(const MeasurementValue().isEmpty, isTrue);
    expect(const MeasurementValue(primary: 1).isEmpty, isFalse);
  });

  test('JSON রাউন্ড-ট্রিপে মান অপরিবর্তিত থাকে', () {
    const value = MeasurementValue(primary: 12.5, secondary: 3, inch: 4);
    expect(MeasurementValue.fromJson(value.toJson()), value);
  });

  test('ফাঁকা JSON-এ শূন্য মান আসে', () {
    expect(
      MeasurementValue.fromJson(<String, dynamic>{}),
      const MeasurementValue(),
    );
  });
}
