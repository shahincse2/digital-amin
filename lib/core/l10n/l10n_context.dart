import 'package:digital_amin/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// `context.l10n.home`-এর মতো সংক্ষেপে অনুবাদ করা লেখা পাওয়ার উপায়।
extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
