import 'package:digital_amin/core/storage/preferences_provider.dart';
import 'package:digital_amin/features/presentation/screens/amin_profile/models/amin_profile.dart';
import 'package:digital_amin/features/presentation/screens/amin_profile/providers/amin_profile_provider.dart';
import 'package:digital_amin/features/presentation/screens/amin_profile/screens/amin_profile_screen.dart';
import 'package:digital_amin/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<ProviderContainer> _container() async {
  final preferences = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('শুরুতে প্রোফাইল ফাঁকা', () async {
    final container = await _container();
    expect(container.read(aminProfileProvider).isEmpty, isTrue);
  });

  test('সেভ করলে ফাঁকা জায়গা কেটে রাখে আর নতুন করে পড়লেও থাকে', () async {
    final container = await _container();
    await container
        .read(aminProfileProvider.notifier)
        .save(
          const AminProfile(
            name: '  রহিম উদ্দিন ',
            mobile: '01712345678',
            licenseNumber: ' ল-১২/২০২০ ',
          ),
        );

    final again = await _container();
    final profile = again.read(aminProfileProvider);
    expect(profile.name, 'রহিম উদ্দিন');
    expect(profile.licenseNumber, 'ল-১২/২০২০');
    expect(profile.mobile, '01712345678');
    expect(profile.isEmpty, isFalse);
  });

  test('বাধ্যতামূলক পাঁচ ঘর ভরলেই প্রোফাইল সম্পূর্ণ', () {
    const full = AminProfile(
      name: 'রহিম',
      fatherName: 'করিম',
      mobile: '01712345678',
      address: 'গাংনী, মেহেরপুর',
      licenseNumber: 'ল-১২',
    );
    expect(full.isComplete, isTrue);
    expect(const AminProfile(name: 'রহিম').isComplete, isFalse);
    expect(
      const AminProfile(
        name: 'রহিম',
        fatherName: 'করিম',
        mobile: '01712345678',
        address: ' ',
        licenseNumber: 'ল-১২',
      ).isComplete,
      isFalse,
    );
  });

  test('নষ্ট সেভ করা লেখা থাকলে ফাঁকা প্রোফাইল দেয়', () async {
    SharedPreferences.setMockInitialValues({'amin_profile_v1': '{oops'});
    final container = await _container();
    expect(container.read(aminProfileProvider).isEmpty, isTrue);
  });

  testWidgets('নাম ছাড়া সেভ হয় না, ভুল মোবাইলে বার্তা আসে', (tester) async {
    // লম্বা ফর্ম: স্ক্রিন বড় না হলে নিচের সেভ বাটন আঁকাই হয় না।
    tester.view
      ..physicalSize = const Size(800, 2400)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final container = await _container();
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('bn'),
          home: AminProfileScreen(),
        ),
      ),
    );

    await tester.enterText(find.byType(TextFormField).at(2), '0123');
    await tester.tap(find.byType(FilledButton));
    await tester.pump();

    expect(container.read(aminProfileProvider).isEmpty, isTrue);
    expect(find.byType(AminProfileScreen), findsOneWidget);
    expect(find.text('নাম লিখুন।'), findsOneWidget);
  });
}
