import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/app/app_scaffold.dart';
import 'package:digital_amin/app/app_strings.dart';
import 'package:digital_amin/core/constants/land_unit_system.dart';
import 'package:digital_amin/core/settings/settings_provider.dart';
import 'package:digital_amin/shared/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../widgets/unit_definition_section.dart';

/// বিঘা ও কানির সংজ্ঞা বেছে নেওয়ার পাতা। এলাকাভেদে মান আলাদা হয়।
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  static const _bighaOptions = [
    SettingOption(
      value: BighaDefinition.governmentNol,
      title: 'সরকারি সূত্র (বর্গ নল)',
      description: '1 বিঘা = 20 × 20 বর্গ নল = 14,400 বর্গফুট',
    ),
    SettingOption(
      value: BighaDefinition.byShotok,
      title: '33 শতক',
      description: '1 বিঘা = 33 শতক = 14,374.8 বর্গফুট',
    ),
  ];

  static const _kaniOptions = [
    SettingOption(
      value: KaniDefinition.governmentNol,
      title: 'সরকারি সূত্র (বর্গ নল)',
      description: '1 কানি = 120 বর্গ নল (8 হাতের নল) = 17,280 বর্গফুট',
    ),
    SettingOption(
      value: KaniDefinition.byShotok,
      title: '40 শতক',
      description: '1 কানি = 40 শতক = 17,424 বর্গফুট',
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final units = ref.watch(landUnitSystemProvider);
    final notifier = ref.read(settingsProvider.notifier);

    return AppScaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppBarWidget(
              title: AppStrings.unitSettings,
              leadingIcon: Icons.arrow_back_ios_new_outlined,
              onLeadingPressed: () => Navigator.pop(context),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  UnitDefinitionSection<BighaDefinition>(
                    title: 'বিঘার হিসাব',
                    hint: 'আপনার এলাকায় যেভাবে চলে সেটি বেছে নিন।',
                    options: _bighaOptions,
                    selected: units.bigha,
                    onSelected: notifier.setBigha,
                  ),
                  const SizedBox(height: 14),
                  UnitDefinitionSection<KaniDefinition>(
                    title: 'কানির হিসাব',
                    hint: 'আপনার এলাকায় যেভাবে চলে সেটি বেছে নিন।',
                    options: _kaniOptions,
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
      child: const Text(
        'পরিবর্তন নতুন হিসাব ও একক রূপান্তরে প্রযোজ্য হবে। '
        'আগে সংরক্ষিত প্লটের মান বদলাবে না। '
        'সরকারি ভূমি অফিসের রেকর্ডই চূড়ান্ত।',
        style: TextStyle(fontSize: 15, color: AppColors.blackColor),
      ),
    );
  }
}
