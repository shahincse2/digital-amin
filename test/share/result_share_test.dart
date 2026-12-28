import 'dart:typed_data';

import 'package:digital_amin/core/l10n/app_language.dart';
import 'package:digital_amin/core/share/share_service.dart';
import 'package:digital_amin/core/storage/preferences_provider.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/calculation_result.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/calculator/utils/result_share_text.dart';
import 'package:digital_amin/features/presentation/screens/calculator/widgets/calculation_result_bottom_sheet.dart';
import 'package:digital_amin/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/measurement_builders.dart';

const _result = CalculationResult(
  squareFeet: 5000,
  bigha: 0.35,
  katha: 6.94,
  shotok: 11.48,
);

class _FakeShare implements ShareService {
  _FakeShare({this.fail = false});

  final bool fail;
  final shared = <String>[];

  @override
  Future<void> shareText(String text) async {
    if (fail) throw Exception('no share target');
    shared.add(text);
  }

  @override
  Future<void> shareFile({
    required String fileName,
    required String content,
    required String text,
  }) async {}

  @override
  Future<void> sharePdf({
    required String fileName,
    required Uint8List bytes,
    required String text,
  }) async {}
}

void main() {
  test('ইংরেজিতে শেয়ারের লেখা: মোট ও সতর্কতা থাকে', () {
    final previous = currentLanguage;
    addTearDown(() {
      currentLanguage = previous;
      currentDigitStyle = previous.digits;
    });
    currentLanguage = AppLanguage.english;
    currentDigitStyle = DigitStyle.english;

    final text = ResultShareText.build(
      lookupAppLocalizations(AppLanguage.english.locale),
      method: MeasurementMethod.feet,
      parts: [const SharePart(LandShape.rectangle, 5000)],
      result: _result,
    );

    expect(text, contains('Digital Amin'));
    expect(text, contains('5000'));
    expect(text, contains('11.48'));
    expect(text, contains('land office'));
    // একটি অংশ হলে আলাদা "অংশ" লাইন থাকে না।
    expect(text, isNot(contains('Part 1')));
  });

  test('একাধিক অংশ থাকলে প্রতিটির লাইন থাকে', () {
    final previous = currentLanguage;
    addTearDown(() {
      currentLanguage = previous;
      currentDigitStyle = previous.digits;
    });
    currentLanguage = AppLanguage.english;
    currentDigitStyle = DigitStyle.english;

    final text = ResultShareText.build(
      lookupAppLocalizations(AppLanguage.english.locale),
      method: MeasurementMethod.feet,
      parts: [
        const SharePart(LandShape.rectangle, 3000),
        const SharePart(LandShape.square, 2000),
      ],
      result: _result,
    );

    expect(text, contains('Part 1'));
    expect(text, contains('Part 2'));
  });

  test('অনিয়মিত জমির ত্রিভুজ-ভাগও শেয়ারে যায়', () {
    final previous = currentLanguage;
    addTearDown(() {
      currentLanguage = previous;
      currentDigitStyle = previous.digits;
    });
    currentLanguage = AppLanguage.english;
    currentDigitStyle = DigitStyle.english;

    final text = ResultShareText.build(
      lookupAppLocalizations(AppLanguage.english.locale),
      method: MeasurementMethod.feet,
      parts: [
        const SharePart(LandShape.rectangle, 2514.72),
        const SharePart(
          LandShape.polygon,
          1270.66,
          triangleAreas: [656.12, 614.55],
        ),
      ],
      result: _result,
    );

    expect(text, contains('Triangle 1: 656.12 sq ft'));
    expect(text, contains('Triangle 2: 614.55 sq ft'));
  });

  test('একটি অংশে একাধিক ত্রিভুজ থাকলেও অংশের লাইন আসে', () {
    final previous = currentLanguage;
    addTearDown(() {
      currentLanguage = previous;
      currentDigitStyle = previous.digits;
    });
    currentLanguage = AppLanguage.english;
    currentDigitStyle = DigitStyle.english;

    final text = ResultShareText.build(
      lookupAppLocalizations(AppLanguage.english.locale),
      method: MeasurementMethod.feet,
      parts: [
        const SharePart(
          LandShape.polygon,
          1270.66,
          triangleAreas: [656.12, 614.55],
        ),
      ],
      result: _result,
    );

    expect(text, contains('Part 1'));
    expect(text, contains('Triangle 2: 614.55 sq ft'));
  });

  Future<void> pumpSheet(WidgetTester tester, ShareService service) async {
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    // রিপোর্টের লেখা অ্যাপের বর্তমান ভাষায় হয়, তাই ইংরেজি ধরে নিই।
    final previous = currentLanguage;
    addTearDown(() {
      currentLanguage = previous;
      currentDigitStyle = previous.digits;
    });
    currentLanguage = AppLanguage.english;
    currentDigitStyle = AppLanguage.english.digits;

    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          shareServiceProvider.overrideWithValue(service),
          sharedPreferencesProvider.overrideWithValue(preferences),
        ],
        child: MaterialApp(
          locale: AppLanguage.english.locale,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: CalculationResultBottomSheet(
              result: _result,
              measurementMethod: MeasurementMethod.feet,
              measurements: [
                shape(LandShape.rectangle, ['100', '50']),
              ],
              sectionAreas: const [5000],
              onSave: () {},
            ),
          ),
        ),
      ),
    );
  }

  /// শেয়ার বাটন → "লেখা হিসেবে" → (আমিনের তথ্য ফাঁকা, তাই) "তথ্য ছাড়াই পাঠান"।
  Future<void> shareAsText(WidgetTester tester) async {
    await tester.tap(find.text('Share'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('As text'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Share without it'));
    await tester.pumpAndSettle();
  }

  testWidgets('শেয়ার বাটনে চাপলে লেখা শেয়ার সার্ভিসে যায়', (tester) async {
    final service = _FakeShare();
    await pumpSheet(tester, service);

    await shareAsText(tester);

    expect(service.shared, hasLength(1));
    expect(service.shared.single, contains('Digital Amin'));
  });

  testWidgets('শেয়ার ব্যর্থ হলে বার্তা দেখায়, ক্র্যাশ নয়', (tester) async {
    await pumpSheet(tester, _FakeShare(fail: true));

    await shareAsText(tester);

    expect(find.text('Could not share. Please try again.'), findsOneWidget);
  });
}
