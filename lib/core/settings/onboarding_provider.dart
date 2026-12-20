import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/preferences_provider.dart';

/// প্রথমবার খোলার গাইড দেখা হয়ে গেছে কি না।
///
/// কী বদলালে (`_v2`) সবাইকে আবার গাইড দেখানো যায়, যদি কখনো বড় নতুন ফিচার আসে।
final onboardingSeenProvider = NotifierProvider<OnboardingSeenNotifier, bool>(
  OnboardingSeenNotifier.new,
);

class OnboardingSeenNotifier extends Notifier<bool> {
  static const _key = 'onboarding_seen_v1';

  @override
  bool build() => ref.read(sharedPreferencesProvider).getBool(_key) ?? false;

  /// গাইড দেখা হয়েছে; পরের বার আর দেখাবে না।
  Future<void> markSeen() async {
    state = true;
    await ref.read(sharedPreferencesProvider).setBool(_key, true);
  }
}
