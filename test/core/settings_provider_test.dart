import 'package:digital_amin/core/constants/land_unit_system.dart';
import 'package:digital_amin/core/l10n/app_language.dart';
import 'package:digital_amin/core/settings/settings_provider.dart';
import 'package:digital_amin/core/settings/settings_repository.dart';
import 'package:digital_amin/core/storage/preferences_provider.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<ProviderContainer> _container(Map<String, Object> stored) async {
  SharedPreferences.setMockInitialValues(stored);
  final preferences = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // ভাষা ও অঙ্কের স্টাইল গ্লোবাল; প্রতি টেস্টের পর ডিফল্টে ফেরাই।
  tearDown(() {
    currentDigitStyle = DigitStyle.bangla;
  });

  test('কিছু সেভ না থাকলে সরকারি সূত্র', () async {
    final container = await _container({});
    expect(container.read(landUnitSystemProvider), LandUnitSystem.standard);
  });

  test('বদলালে state বদলায় ও সেভ হয়; নতুন container-এ ফিরে আসে', () async {
    final container = await _container({});

    container.read(settingsProvider.notifier)
      ..setKani(KaniDefinition.byShotok)
      ..setBigha(BighaDefinition.byShotok);

    final units = container.read(landUnitSystemProvider);
    expect(units.kani, KaniDefinition.byShotok);
    expect(units.bigha, BighaDefinition.byShotok);

    // সেভ পেছনে চলে; একটু অপেক্ষা করে নতুন container দিয়ে পড়ি।
    await Future<void>.delayed(Duration.zero);
    final preferences = await SharedPreferences.getInstance();
    final reopened = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
    );
    addTearDown(reopened.dispose);

    expect(reopened.read(landUnitSystemProvider), units);
  });

  test('একই মান আবার বাছলে কিছু বদলায় না', () async {
    final container = await _container({});
    var changes = 0;
    container.listen(settingsProvider, (_, _) => changes++);

    container
        .read(settingsProvider.notifier)
        .setKani(KaniDefinition.governmentNol);

    expect(changes, 0);
  });

  test('অচেনা সেভ করা মান পেলে ডিফল্ট', () async {
    final container = await _container({
      SettingsRepository.kaniKey: 'unknown',
      SettingsRepository.bighaKey: 'byShotok',
    });

    final units = container.read(landUnitSystemProvider);
    expect(units.kani, KaniDefinition.governmentNol);
    expect(units.bigha, BighaDefinition.byShotok);
  });

  test('ভাষা ডিফল্ট বাংলা', () async {
    final container = await _container({});
    expect(container.read(settingsProvider).language, AppLanguage.bangla);
    expect(currentDigitStyle, DigitStyle.bangla);
  });

  test('English বাছলে অঙ্ক বদলায় এবং সেভ হয়', () async {
    final container = await _container({});
    expect('5.48 শতক'.localized, '৫.৪৮ শতক');

    container.read(settingsProvider.notifier).setLanguage(AppLanguage.english);
    expect(currentDigitStyle, DigitStyle.english);
    expect('5.48 শতক'.localized, '5.48 শতক');

    await Future<void>.delayed(Duration.zero);
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString(SettingsRepository.languageKey), 'english');
  });

  test('সেভ করা ভাষা অ্যাপ খুললে ফিরে আসে', () async {
    final container = await _container({
      SettingsRepository.languageKey: 'english',
    });

    expect(container.read(settingsProvider).language, AppLanguage.english);
    expect(currentDigitStyle, DigitStyle.english);
  });

  test('অচেনা ভাষার মান পেলে বাংলা', () async {
    final container = await _container({SettingsRepository.languageKey: 'x'});
    expect(container.read(settingsProvider).language, AppLanguage.bangla);
  });
}
