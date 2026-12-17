import 'package:digital_amin/l10n/app_localizations.dart';

import 'app_language.dart';

/// `BuildContext` ছাড়া (service, model, utils) বেছে নেওয়া ভাষার লেখা পাওয়ার উপায়।
///
/// উইজেটের ভেতরে সবসময় `context.l10n` ব্যবহার করুন; সেটা ভাষা বদলালে নিজে আবার আঁকে।
/// এটা প্রতিবার ডাকার সময়ের ভাষা ধরে, তাই শুধু "এখনই লেখা বানানো"র জন্য।
AppLocalizations get appL10n => lookupAppLocalizations(currentLanguage.locale);
