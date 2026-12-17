import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/land_unit_system.dart';
import '../storage/preferences_provider.dart';
import '../l10n/app_language.dart';
import '../utils/digit_style.dart';
import '../utils/rebuild_app.dart';
import 'app_settings.dart';
import 'settings_repository.dart';

/// অ্যাপের সেটিংস। বদলালে সাথে সাথে ফোনে সেভ হয়।
final settingsProvider = NotifierProvider<SettingsNotifier, AppSettings>(
  SettingsNotifier.new,
);

/// শুধু বিঘা/কানির সংজ্ঞা। হিসাব ও রূপান্তর এটি দেখে।
final landUnitSystemProvider = Provider<LandUnitSystem>(
  (ref) => ref.watch(settingsProvider.select((settings) => settings.units)),
);

class SettingsNotifier extends Notifier<AppSettings> {
  SettingsRepository get _repository =>
      SettingsRepository(ref.read(sharedPreferencesProvider));

  @override
  AppSettings build() {
    final settings = _repository.load();
    _apply(settings.language);
    return settings;
  }

  void setKani(KaniDefinition kani) {
    _update(state.copyWith(units: state.units.copyWith(kani: kani)));
  }

  void setBigha(BighaDefinition bigha) {
    _update(state.copyWith(units: state.units.copyWith(bigha: bigha)));
  }

  /// ভাষা বদলায় (অঙ্কও সাথে)। চলমান সব লেখা নতুন ভাষায় আবার আঁকা হয়।
  void setLanguage(AppLanguage language) {
    if (language == state.language) return;
    _apply(language);
    _update(state.copyWith(language: language));
    rebuildWholeApp();
  }

  void _apply(AppLanguage language) {
    currentLanguage = language;
    currentDigitStyle = language.digits;
  }

  /// পর্দায় সাথে সাথে বদলায়; সেভ পেছনে চলে। সেভ ব্যর্থ হলে শুধু লগ হয়।
  void _update(AppSettings next) {
    if (next == state) return;
    state = next;

    unawaited(
      _repository.save(next).onError<Object>((error, stack) {
        debugPrint('Could not save settings: $error\n$stack');
      }),
    );
  }
}
