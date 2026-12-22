import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/calculator/widgets/measurement_card_section.dart';
import 'package:digital_amin/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _host(MeasurementMethod method, LandShape shape, {int resetCount = 0}) {
  return MaterialApp(
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(
      body: SingleChildScrollView(
        child: MeasurementCardSection(
          measurementMethod: method,
          landShape: shape,
          resetCount: resetCount,
          onMeasurementChanged: (_) {},
        ),
      ),
    ),
  );
}

List<String> _texts(WidgetTester tester) => [
  for (final field in tester.widgetList<TextField>(find.byType(TextField)))
    field.controller!.text,
];

void main() {
  setUp(() {
    currentDigitStyle = DigitStyle.english;
    addTearDown(() => currentDigitStyle = DigitStyle.bangla);
  });

  void bigScreen(WidgetTester tester) {
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }

  testWidgets('আকৃতি বদলালে লেখা মাপ নতুন আকৃতিতে যায়', (tester) async {
    bigScreen(tester);
    await tester.pumpWidget(_host(MeasurementMethod.feet, LandShape.rectangle));
    // প্রথম ঘর = দৈর্ঘ্যের ফুট, তৃতীয় ঘর = প্রস্থের ফুট।
    await tester.enterText(find.byType(TextField).at(0), '68');
    await tester.enterText(find.byType(TextField).at(2), '32');

    await tester.pumpWidget(_host(MeasurementMethod.feet, LandShape.triangle));
    await tester.pump();

    // ত্রিভুজ: ভূমি ← দৈর্ঘ্য, উচ্চতা ← প্রস্থ।
    expect(_texts(tester).first, '68');
    expect(_texts(tester), contains('32'));
  });

  testWidgets('মাধ্যম বদলালে মাপ রূপান্তর হয়ে থাকে (৬৮ ফুট = ৬.৮ লিংক)', (
    tester,
  ) async {
    bigScreen(tester);
    await tester.pumpWidget(_host(MeasurementMethod.feet, LandShape.square));
    await tester.enterText(find.byType(TextField).at(0), '68');

    await tester.pumpWidget(_host(MeasurementMethod.guniya, LandShape.square));
    await tester.pump();

    expect(_texts(tester).first, '6.8');
  });

  testWidgets('রিসেট সংখ্যা বদলালে ঘর ফাঁকা হয়, ঘরের সংখ্যা একই থাকে', (
    tester,
  ) async {
    bigScreen(tester);
    await tester.pumpWidget(_host(MeasurementMethod.feet, LandShape.rectangle));
    final count = find.byType(TextField).evaluate().length;
    await tester.enterText(find.byType(TextField).at(0), '68');

    await tester.pumpWidget(
      _host(MeasurementMethod.feet, LandShape.rectangle, resetCount: 1),
    );
    await tester.pump();

    expect(find.byType(TextField), findsNWidgets(count));
    expect(_texts(tester).every((text) => text.isEmpty), isTrue);
  });
}
