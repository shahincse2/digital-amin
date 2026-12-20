import 'package:digital_amin/core/app_info/app_version_provider.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/l10n/app_localizations.dart';
import 'package:digital_amin/shared/widgets/app_version_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _app(Locale locale) {
  return ProviderScope(
    overrides: [appVersionProvider.overrideWith((ref) async => '1.2.3')],
    child: MaterialApp(
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(body: AppVersionText()),
    ),
  );
}

void main() {
  testWidgets('ইংরেজিতে সংস্করণ নম্বর দেখায়', (tester) async {
    await tester.pumpWidget(_app(const Locale('en')));
    await tester.pumpAndSettle();
    // অঙ্কের ধরন গ্লোবাল সেটিং থেকে আসে (ডিফল্ট বাংলা), তাই একই নিয়মে মিলিয়ে দেখি।
    expect(find.textContaining('Version'), findsOneWidget);
    expect(find.textContaining('1.2.3'.localized), findsOneWidget);
  });

  testWidgets('বাংলায় "সংস্করণ" লেখা দেখায়', (tester) async {
    await tester.pumpWidget(_app(const Locale('bn')));
    await tester.pumpAndSettle();
    expect(find.textContaining('সংস্করণ'), findsOneWidget);
  });
}
