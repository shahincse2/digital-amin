import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/decimal_text.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/material.dart';

import '../../history/presentation/utils/history_text.dart';
import '../models/land_price_record.dart';
import '../utils/taka_text.dart';

/// সেভ করা একটি মূল্যের হিসাব; ডানে মোছার বোতাম।
class LandPriceRecordCard extends StatelessWidget {
  const LandPriceRecordCard({
    super.key,
    required this.record,
    required this.onDelete,
  });

  final LandPriceRecord record;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final amount = DecimalText.trimmed(record.amount, digits: 4).localized;
    final price = TakaText.format(record.price).localized;
    const small = TextStyle(fontSize: 15, color: AppColors.textSecondary);

    return Card(
      elevation: 1.5,
      margin: EdgeInsets.zero,
      color: AppColors.cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 4, 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.landPriceTaka(TakaText.format(record.total).localized),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.landPriceRecordAmount(
                      amount,
                      record.amountUnit.shortLabel,
                    ),
                    style: small,
                  ),
                  Text(
                    l10n.landPriceRecordRate(
                      price,
                      record.priceUnit.shortLabel,
                    ),
                    style: small,
                  ),
                  Text(HistoryText.date(l10n, record.createdAt), style: small),
                ],
              ),
            ),
            IconButton(
              tooltip: l10n.landPriceDelete,
              onPressed: onDelete,
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
      ),
    );
  }
}
