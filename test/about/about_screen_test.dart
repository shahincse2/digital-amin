import 'package:digital_amin/core/l10n/app_language.dart';
import 'package:digital_amin/features/presentation/screens/about/screens/about_screen.dart';
import 'package:digital_amin/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _app(Locale locale) {
  return ProviderScope(
    child: MaterialApp(
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: const AboutScreen(),
    ),
  );
}

void main() {
  for (final language in AppLanguage.values) {
    testWidgets('${language.name}: সতর্কতা ও সব অংশ দেখায়', (tester) async {
      // লম্বা পর্দা, যাতে ListView-এর সব কার্ড একসাথে তৈরি হয়।
      tester.view.physicalSize = const Size(800, 3000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(_app(language.locale));
      final l10n = AppLocalizations.of(
        tester.element(find.byType(AboutScreen)),
      );

      expect(find.text(l10n.aboutNoticeTitle), findsOneWidget);
      expect(find.text(l10n.aboutNoticeBody), findsOneWidget);
      expect(find.text(l10n.aboutRulesTitle), findsOneWidget);
      expect(find.text(l10n.aboutVariantsTitle), findsOneWidget);
      expect(find.text(l10n.aboutPrivacyTitle), findsOneWidget);
    });
  }

  testWidgets('বড় ফন্টেও ওভারফ্লো হয় না', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(360, 640),
          textScaler: TextScaler.linear(2),
        ),
        child: _app(AppLanguage.bangla.locale),
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
