import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/app/app_scaffold.dart';
import 'package:digital_amin/core/constants/land_unit_system.dart';
import 'package:digital_amin/core/l10n/app_language.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/settings/settings_provider.dart';
import 'package:digital_amin/l10n/app_localizations.dart';
import 'package:digital_amin/shared/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../widgets/setting_section.dart';

/// ভাষা এবং বিঘা ও কানির সংজ্ঞা বেছে নেওয়ার পাতা। এলাকাভেদে মান আলাদা হয়।
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final units = ref.watch(landUnitSystemProvider);
    final language = ref.watch(settingsProvider.select((s) => s.language));
    final notifier = ref.read(settingsProvider.notifier);

    return AppScaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppBarWidget(
              title: l10n.settingsTitle,
              leadingIcon: Icons.arrow_back_ios_new_outlined,
              onLeadingPressed: () => Navigator.pop(context),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  SettingSection<AppLanguage>(
                    title: l10n.languageTitle,
                    hint: l10n.languageHint,
                    options: _languageOptions(l10n),
                    selected: language,
                    onSelected: notifier.setLanguage,
                  ),
                  const SizedBox(height: 14),
                  SettingSection<BighaDefinition>(
                    title: l10n.bighaTitle,
                    hint: l10n.definitionHint,
                    options: _bighaOptions(l10n),
                    selected: units.bigha,
                    onSelected: notifier.setBigha,
                  ),
                  const SizedBox(height: 14),
                  SettingSection<KaniDefinition>(
                    title: l10n.kaniTitle,
                    hint: l10n.definitionHint,
                    options: _kaniOptions(l10n),
                    selected: units.kani,
                    onSelected: notifier.setKani,
                  ),
                  const SizedBox(height: 6),
                  const _Note(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ভাষার নাম নিজ ভাষাতেই লেখা (ARB-তে দুই ফাইলেই একই)।
  List<SettingOption<AppLanguage>> _languageOptions(AppLocalizations l10n) => [
    SettingOption(
      value: AppLanguage.bangla,
      title: l10n.languageBangla,
      description: l10n.languageBanglaDescription,
    ),
    SettingOption(
      value: AppLanguage.english,
      title: l10n.languageEnglish,
      description: l10n.languageEnglishDescription,
    ),
  ];

  List<SettingOption<BighaDefinition>> _bighaOptions(AppLocalizations l10n) => [
    SettingOption(
      value: BighaDefinition.governmentNol,
      title: l10n.optionGovernment,
      description: l10n.bighaGovernmentDescription,
    ),
    SettingOption(
      value: BighaDefinition.byShotok,
      title: l10n.optionBigha33,
      description: l10n.bighaShotokDescription,
    ),
  ];

  List<SettingOption<KaniDefinition>> _kaniOptions(AppLocalizations l10n) => [
    SettingOption(
      value: KaniDefinition.governmentNol,
      title: l10n.optionGovernment,
      description: l10n.kaniGovernmentDescription,
    ),
    SettingOption(
      value: KaniDefinition.byShotok,
      title: l10n.optionKani40,
      description: l10n.kaniShotokDescription,
    ),
  ];
}

class _Note extends StatelessWidget {
  const _Note();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.noteBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.noteBorder),
      ),
      child: Text(
        context.l10n.settingsNote,
        style: const TextStyle(fontSize: 15, color: AppColors.blackColor),
      ),
    );
  }
}
