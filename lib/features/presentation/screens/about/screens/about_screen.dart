import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/app/app_scaffold.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/shared/widgets/app_bar_widget.dart';
import 'package:digital_amin/shared/widgets/app_version_text.dart';
import 'package:flutter/material.dart';

import '../widgets/about_section_card.dart';

/// অ্যাপের পরিচিতি, সরকারি রেকর্ড নিয়ে সতর্কতা, হিসাবের নিয়ম ও তথ্যের গোপনীয়তা।
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AppScaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppBarWidget(
              title: l10n.aboutTitle,
              leadingIcon: Icons.arrow_back_ios_new_outlined,
              onLeadingPressed: () => Navigator.pop(context),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text(
                    l10n.appName,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const AppVersionText(
                    style: TextStyle(
                      fontSize: 15,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.aboutAppSummary,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: AppColors.blackColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AboutSectionCard(
                    icon: Icons.warning_amber_rounded,
                    title: l10n.aboutNoticeTitle,
                    body: l10n.aboutNoticeBody,
                    isNotice: true,
                  ),
                  const SizedBox(height: 12),
                  AboutSectionCard(
                    icon: Icons.calculate_outlined,
                    title: l10n.aboutRulesTitle,
                    body: l10n.aboutRulesBody,
                  ),
                  const SizedBox(height: 12),
                  AboutSectionCard(
                    icon: Icons.tune,
                    title: l10n.aboutVariantsTitle,
                    body: l10n.aboutVariantsBody,
                  ),
                  const SizedBox(height: 12),
                  AboutSectionCard(
                    icon: Icons.lock_outline,
                    title: l10n.aboutPrivacyTitle,
                    body: l10n.aboutPrivacyBody,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
