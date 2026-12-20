import 'package:digital_amin/core/l10n/app_language.dart';
import 'package:digital_amin/core/settings/onboarding_provider.dart';
import 'package:digital_amin/core/storage/preferences_provider.dart';
import 'package:digital_amin/features/presentation/screens/onboarding/screens/onboarding_screen.dart';
import 'package:digital_amin/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _app(Locale locale, VoidCallback onDone) {
  return MaterialApp(
    locale: locale,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: OnboardingScreen(onDone: onDone),
  );
}

void main() {
  test('প্রথমে false, markSeen-এর পর true ও সংরক্ষিত', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    );
    addTearDown(container.dispose);

    expect(container.read(onboardingSeenProvider), isFalse);
    await container.read(onboardingSeenProvider.notifier).markSeen();
    expect(container.read(onboardingSeenProvider), isTrue);
    expect(prefs.getBool('onboarding_seen_v1'), isTrue);
  });

  for (final language in AppLanguage.values) {
    testWidgets('${language.name}: ৪ ধাপ পেরিয়ে শুরু করুন', (tester) async {
      tester.view.physicalSize = const Size(360, 740);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      var done = 0;
      await tester.pumpWidget(_app(language.locale, () => done++));
      final l10n = AppLocalizations.of(
        tester.element(find.byType(OnboardingScreen)),
      );

      expect(find.text(l10n.onboardingTitle1), findsOneWidget);
      for (var i = 0; i < 3; i++) {
        await tester.tap(find.text(l10n.onboardingNext));
        await tester.pumpAndSettle();
      }
      expect(find.text(l10n.onboardingTitle4), findsOneWidget);
      // "বাদ দিন" জায়গা ধরে রাখে কিন্তু অদৃশ্য ও চাপা যায় না।
      final skipBox = tester.widget<Visibility>(
        find.ancestor(
          of: find.text(l10n.onboardingSkip),
          matching: find.byType(Visibility),
        ),
      );
      expect(skipBox.visible, isFalse);

      await tester.tap(find.text(l10n.onboardingStart));
      expect(done, 1);
    });
  }

  testWidgets('বাদ দিন চাপলে শেষ হয়', (tester) async {
    tester.view.physicalSize = const Size(360, 740);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    var done = 0;
    await tester.pumpWidget(
      _app(AppLanguage.values.first.locale, () => done++),
    );
    final l10n = AppLocalizations.of(
      tester.element(find.byType(OnboardingScreen)),
    );
    await tester.tap(find.text(l10n.onboardingSkip));
    expect(done, 1);
  });

  testWidgets('বড় ফন্টে ওভারফ্লো হয় না', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(textScaler: TextScaler.linear(2)),
        child: _app(AppLanguage.values.first.locale, () {}),
      ),
    );
    expect(tester.takeException(), isNull);
  });
}
