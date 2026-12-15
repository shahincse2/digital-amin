import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_input_group.dart';
import 'package:digital_amin/features/presentation/screens/calculator/utils/measurement_group_factory.dart';
import 'package:flutter_test/flutter_test.dart';

void _disposeAll(List<MeasurementInputGroup> groups) {
  for (final group in groups) {
    group.dispose();
  }
}

List<String> _titles(List<MeasurementInputGroup> groups) {
  final titles = [for (final g in groups) g.title];
  // controller-গুলো টেস্টেই dispose করা হলো।
  _disposeAll(groups);
  return titles;
}

void main() {
  test('আয়তক্ষেত্র: সাধারণ ও বিস্তারিত মোড', () {
    expect(_titles(MeasurementGroupFactory.create(LandShape.rectangle)), [
      'দৈর্ঘ্য',
      'প্রস্থ',
    ]);
    expect(
      _titles(
        MeasurementGroupFactory.create(
          LandShape.rectangle,
          detailedRectangle: true,
        ),
      ),
      ['উত্তর আইল', 'পূর্ব আইল', 'দক্ষিণ আইল', 'পশ্চিম আইল', 'কর্ণ'],
    );
  });

  test('ত্রিভুজ: ভূমি+উচ্চতা বনাম ৩ বাহু', () {
    expect(_titles(MeasurementGroupFactory.create(LandShape.triangle)), [
      'ভূমি',
      'উচ্চতা',
    ]);
    expect(
      _titles(
        MeasurementGroupFactory.create(LandShape.triangle, heronTriangle: true),
      ),
      ['বাহু ১', 'বাহু ২', 'বাহু ৩'],
    );
  });

  test('বহুভুজ: প্রতি ত্রিভুজে ৩টি বাহু', () {
    final groups = MeasurementGroupFactory.create(
      LandShape.polygon,
      polygonTriangles: 2,
    );
    expect(groups, hasLength(6));
    expect(groups[3].title, 'ত্রিভুজ 2 — বাহু 1');
    _disposeAll(groups);
  });

  test('প্রতিটি আকৃতিতে অন্তত একটি ঘর', () {
    for (final shape in LandShape.values) {
      final groups = MeasurementGroupFactory.create(shape);
      expect(groups, isNotEmpty, reason: shape.name);
      _disposeAll(groups);
    }
  });
}
