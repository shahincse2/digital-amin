import 'package:digital_amin/features/presentation/screens/calculator/models/group_title.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/core/l10n/app_language.dart';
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
      GroupTitle.length,
      GroupTitle.width,
    ]);
    expect(
      _titles(
        MeasurementGroupFactory.create(
          LandShape.rectangle,
          detailedRectangle: true,
        ),
      ),
      [
        GroupTitle.north,
        GroupTitle.east,
        GroupTitle.south,
        GroupTitle.west,
        GroupTitle.diagonal,
      ],
    );
  });

  test('ত্রিভুজ: ভূমি+উচ্চতা বনাম ৩ বাহু', () {
    expect(_titles(MeasurementGroupFactory.create(LandShape.triangle)), [
      GroupTitle.base,
      GroupTitle.height,
    ]);
    expect(
      _titles(
        MeasurementGroupFactory.create(LandShape.triangle, heronTriangle: true),
      ),
      [GroupTitle.side1, GroupTitle.side2, GroupTitle.side3],
    );
  });

  test('বহুভুজ: প্রতি ত্রিভুজে ৩টি বাহু', () {
    final groups = MeasurementGroupFactory.create(
      LandShape.polygon,
      polygonTriangles: 2,
    );
    expect(groups, hasLength(6));
    expect(groups[3].title, GroupTitle.triangleSide(2, 1));
    _disposeAll(groups);
  });

  test('ঘরের নাম বেছে নেওয়া ভাষায় দেখায়', () {
    final previous = currentLanguage;
    addTearDown(() {
      currentLanguage = previous;
      currentDigitStyle = previous.digits;
    });

    currentLanguage = AppLanguage.english;
    currentDigitStyle = DigitStyle.english;
    expect(GroupTitle.display(GroupTitle.length), 'Length');
    expect(
      GroupTitle.display(GroupTitle.triangleSide(2, 1)),
      'Triangle 2 — Side 1',
    );
    // আগের সংস্করণে সেভ হওয়া বাংলা নামও ঠিকমতো চেনা যায়।
    expect(GroupTitle.display('দৈর্ঘ্য'), 'Length');
    expect(GroupTitle.display('ত্রিভুজ 2 — বাহু 1'), 'Triangle 2 — Side 1');

    currentLanguage = AppLanguage.bangla;
    currentDigitStyle = DigitStyle.bangla;
    expect(GroupTitle.display(GroupTitle.length), 'দৈর্ঘ্য');
    expect(GroupTitle.display('অজানা নাম'), 'অজানা নাম');
  });

  test('প্রতিটি আকৃতিতে অন্তত একটি ঘর', () {
    for (final shape in LandShape.values) {
      final groups = MeasurementGroupFactory.create(shape);
      expect(groups, isNotEmpty, reason: shape.name);
      _disposeAll(groups);
    }
  });
}
