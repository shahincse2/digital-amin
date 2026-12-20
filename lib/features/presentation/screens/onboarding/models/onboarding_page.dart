import 'package:digital_amin/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart' show Icons;

/// গাইডের একটি ধাপ: আইকন, শিরোনাম ও ব্যাখ্যা।
class OnboardingPage {
  const OnboardingPage({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  /// গাইডের সব ধাপ, বেছে নেওয়া ভাষায়।
  static List<OnboardingPage> all(AppLocalizations l10n) => [
    OnboardingPage(
      icon: Icons.calculate_outlined,
      title: l10n.onboardingTitle1,
      body: l10n.onboardingBody1,
    ),
    OnboardingPage(
      icon: Icons.straighten_outlined,
      title: l10n.onboardingTitle2,
      body: l10n.onboardingBody2,
    ),
    OnboardingPage(
      icon: Icons.folder_open_outlined,
      title: l10n.onboardingTitle3,
      body: l10n.onboardingBody3,
    ),
    OnboardingPage(
      icon: Icons.cloud_upload_outlined,
      title: l10n.onboardingTitle4,
      body: l10n.onboardingBody4,
    ),
  ];
}
