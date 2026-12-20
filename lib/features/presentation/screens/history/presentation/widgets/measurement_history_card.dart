import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/decimal_text.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/material.dart';

import '../../../../../../app/app_colors.dart';
import '../../domain/entities/measurement_history.dart';
import '../utils/history_text.dart';

class MeasurementHistoryCard extends StatelessWidget {
  const MeasurementHistoryCard({
    super.key,
    required this.item,
    required this.onFavoriteTap,
    required this.onTap,
  });

  final MeasurementHistory item;
  final VoidCallback onFavoriteTap;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.borderColor),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    HistoryText.title(context.l10n, item),
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColors.blackColor,
                    ),
                  ),

                  const SizedBox(height: 5),

                  _LinkSubtitle(item: item),
                ],
              ),
            ),

            const SizedBox(width: 8),

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  context.l10n.shotokAmount(
                    DecimalText.trimmed(item.shotok).localized,
                  ),
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),

                const SizedBox(height: 2),

                IconButton(
                  tooltip: item.isFavorite
                      ? context.l10n.historyFavoriteRemove
                      : context.l10n.historyFavoriteAdd,
                  onPressed: onFavoriteTap,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 48,
                    minHeight: 48,
                  ),
                  icon: Icon(
                    item.isFavorite ? Icons.star : Icons.star_border,
                    size: 28,
                    color: item.isFavorite
                        ? AppColors.accentColor
                        : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// কার্ডের নিচের লাইন: প্লটের সাথে যুক্ত থাকলে দাগ নম্বর, নইলে "যুক্ত করা হয়নি"।
class _LinkSubtitle extends StatelessWidget {
  const _LinkSubtitle({required this.item});

  final MeasurementHistory item;

  @override
  Widget build(BuildContext context) {
    if (!item.isLinked) {
      return Text(
        context.l10n.historyNotLinked,
        style: const TextStyle(fontSize: 15, color: AppColors.textSecondary),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const ExcludeSemantics(
          child: Icon(Icons.attach_file, size: 18, color: AppColors.blackColor),
        ),
        const SizedBox(width: 3),
        Flexible(
          child: Text(
            context.l10n.historyLinkedTo('${item.dagNumber}'.localized),
            style: const TextStyle(fontSize: 15, color: AppColors.accentColor),
          ),
        ),
      ],
    );
  }
}
