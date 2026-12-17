import 'dart:ui';

import '../utils/digit_style.dart';

/// অ্যাপের ভাষা। বাংলা ভাষায় বাংলা অঙ্ক, ইংরেজিতে ইংরেজি অঙ্ক চলে।
enum AppLanguage {
  bangla(Locale('bn'), DigitStyle.bangla),
  english(Locale('en'), DigitStyle.english);

  const AppLanguage(this.locale, this.digits);

  /// Flutter-এর `MaterialApp.locale`।
  final Locale locale;

  /// এই ভাষার অঙ্কের স্টাইল।
  final DigitStyle digits;
}

/// এই মুহূর্তে বেছে নেওয়া ভাষা।
///
/// শুধু `SettingsNotifier` এটা বদলায়। উইজেটের বাইরের কোড (service, model)
/// `appL10n` দিয়ে এখান থেকে লেখা পায়।
AppLanguage currentLanguage = AppLanguage.bangla;
