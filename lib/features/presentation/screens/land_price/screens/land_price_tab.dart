import 'dart:async';

import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/shared/utils/app_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../settings/widgets/unit_definition_banner.dart';
import '../providers/land_price_provider.dart';
import '../widgets/land_price_input_card.dart';
import '../widgets/land_price_quantity_card.dart';
import '../widgets/land_price_result_card.dart';
import 'land_price_history_screen.dart';

/// "জমির মূল্য" ট্যাব: দাম + একক, জমির পরিমাণ + একক, নিচে মোট মূল্য।
class LandPriceTab extends ConsumerStatefulWidget {
  const LandPriceTab({super.key});

  @override
  ConsumerState<LandPriceTab> createState() => _LandPriceTabState();
}

class _LandPriceTabState extends ConsumerState<LandPriceTab> {
  final TextEditingController _price = TextEditingController();
  final TextEditingController _amount = TextEditingController();

  @override
  void dispose() {
    _price.dispose();
    _amount.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final messenger = ScaffoldMessenger.of(context);
    final message = context.l10n.landPriceSavedMessage;
    final saved = await ref.read(landPriceProvider.notifier).save();
    if (saved && mounted) AppSnackBar.showOn(messenger, message);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(landPriceProvider);
    final notifier = ref.read(landPriceProvider.notifier);
    final error = state.error;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      child: Column(
        children: [
          const UnitDefinitionBanner(),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const LandPriceHistoryScreen(),
                ),
              ),
              icon: const Icon(Icons.history),
              label: Text(
                context.l10n.landPriceSavedList,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
          LandPriceInputCard(
            controller: _price,
            selectedUnit: state.priceUnit,
            onChanged: notifier.updatePrice,
            onUnitChanged: notifier.selectPriceUnit,
          ),
          const SizedBox(height: 14),
          LandPriceQuantityCard(
            controller: _amount,
            selectedUnit: state.amountUnit,
            onChanged: notifier.updateAmount,
            onUnitChanged: notifier.selectAmountUnit,
          ),
          if (error != null) ...[
            const SizedBox(height: 8),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                error,
                style: const TextStyle(
                  color: AppColors.errorTextColor,
                  fontSize: 14,
                ),
              ),
            ),
          ],
          const SizedBox(height: 14),
          LandPriceResultCard(
            result: state.result,
            isSaved: state.isSaved,
            onSave: () => unawaited(_save()),
          ),
        ],
      ),
    );
  }
}
