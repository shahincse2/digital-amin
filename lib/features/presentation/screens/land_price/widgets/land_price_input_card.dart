import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/number_parser.dart';
import 'package:digital_amin/core/utils/number_words.dart';
import 'package:flutter/material.dart';

import '../../converter/models/land_unit.dart';
import '../providers/land_price_provider.dart';
import 'land_price_card.dart';
import 'price_number_field.dart';

/// প্রথম কার্ড: দাম লেখা (নিচে কথায়) + সেই দাম কোন এককের তা চিপে বাছা।
/// চিপের সারি আঙুলে টেনে সরানো যায়।
class LandPriceInputCard extends StatelessWidget {
  const LandPriceInputCard({
    super.key,
    required this.controller,
    required this.selectedUnit,
    required this.onChanged,
    required this.onUnitChanged,
  });

  final TextEditingController controller;
  final LandUnit selectedUnit;
  final ValueChanged<String> onChanged;
  final ValueChanged<LandUnit> onUnitChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return LandPriceCard(
      title: l10n.landPriceHowMuchTitle,
      children: [
        PriceNumberField(
          controller: controller,
          label: l10n.landPriceAmountLabel,
          onChanged: onChanged,
        ),
        _PriceWords(controller: controller),
        const SizedBox(height: 16),
        Text(l10n.landPricePerUnitTitle, style: const TextStyle(fontSize: 17)),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final unit in landPriceUnits)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: ChoiceChip(
                    label: Text(
                      l10n.landPricePerUnitChip(unit.shortLabel),
                      style: const TextStyle(fontSize: 16),
                    ),
                    selected: unit == selectedUnit,
                    onSelected: (_) => onUnitChanged(unit),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// ঘরের সংখ্যা কথায় (ছোট হরফে)। ঘর ফাঁকা বা অচেনা হলে কিছু দেখায় না।
class _PriceWords extends StatelessWidget {
  const _PriceWords({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final bangla = Localizations.localeOf(context).languageCode == 'bn';

    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        final words = NumberWords.of(
          NumberParser.normalize(value.text),
          bangla: bangla,
        );
        if (words == null) return const SizedBox.shrink();

        return Padding(
          padding: const EdgeInsets.fromLTRB(12, 6, 12, 0),
          child: Text(
            context.l10n.landPriceTaka(words),
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        );
      },
    );
  }
}
