import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/settings/settings_provider.dart';
import 'package:digital_amin/core/utils/decimal_text.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../screens/settings_screen.dart';

/// চলতি বিঘা ও কানির মান দেখায় এবং ছুঁলে সেটিংস পাতা খোলে।
///
/// যেসব পাতার ফলাফল এই সংজ্ঞার উপর নির্ভর করে (যেমন একক রূপান্তর) সেখানে
/// বসানো হয়, যাতে ব্যবহারকারী জানেন কোন মানে হিসাব হচ্ছে।
class UnitDefinitionBanner extends ConsumerWidget {
  const UnitDefinitionBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final units = ref.watch(landUnitSystemProvider);
    final bigha = DecimalText.grouped(units.squareFeetPerBigha).localized;
    final kani = DecimalText.grouped(units.squareFeetPerKani).localized;

    return Semantics(
      button: true,
      hint: context.l10n.bannerHint,
      child: Material(
        color: AppColors.noteBackground,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
          ),
          child: Container(
            constraints: const BoxConstraints(minHeight: 56),
            padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.noteBorder),
            ),
            child: Row(
              children: [
                const ExcludeSemantics(
                  child: Icon(
                    Icons.tune,
                    size: 22,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    context.l10n.bannerText(bigha, kani),
                    style: const TextStyle(
                      fontSize: 15,
                      color: AppColors.blackColor,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  context.l10n.bannerChange,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),
                const ExcludeSemantics(
                  child: Icon(
                    Icons.chevron_right,
                    color: AppColors.primaryColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
