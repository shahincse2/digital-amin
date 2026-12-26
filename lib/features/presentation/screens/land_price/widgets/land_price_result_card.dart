import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/decimal_text.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/core/utils/number_words.dart';
import 'package:flutter/material.dart';

import '../models/land_price_result.dart';
import '../utils/taka_text.dart';

/// ফলাফল: মোট মূল্য বড় করে, নিচে প্রতি শতকের দাম এবং সেভ বাটন।
class LandPriceResultCard extends StatelessWidget {
  const LandPriceResultCard({
    super.key,
    required this.result,
    required this.isSaved,
    required this.onSave,
  });

  final LandPriceResult? result;
  final bool isSaved;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final value = result;

    return Card(
      elevation: 2,
      margin: EdgeInsets.zero,
      color: AppColors.selectedCardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: value == null
            ? Text(l10n.landPriceHint, style: const TextStyle(fontSize: 16))
            : Semantics(
                liveRegion: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.landPriceTotalTitle,
                      style: const TextStyle(fontSize: 17),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.landPriceTaka(_taka(value.total)),
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    _totalWords(context, value.total),
                    const SizedBox(height: 8),
                    Text(
                      l10n.landPricePerShotok(_taka(value.perShotok)),
                      style: const TextStyle(fontSize: 16),
                    ),
                    Text(
                      l10n.landPricePerKatha(_taka(value.perKatha)),
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: isSaved ? null : onSave,
                        icon: Icon(isSaved ? Icons.check : Icons.save_outlined),
                        label: Text(
                          isSaved
                              ? l10n.landPriceSavedDone
                              : l10n.landPriceSave,
                          style: const TextStyle(fontSize: 17),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  String _taka(double value) => TakaText.format(value).localized;

  /// মোট মূল্য কথায় (ছোট হরফে); না পারলে কিছু দেখায় না।
  Widget _totalWords(BuildContext context, double total) {
    final bangla = Localizations.localeOf(context).languageCode == 'bn';
    final words = NumberWords.of(DecimalText.trimmed(total), bangla: bangla);
    if (words == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Text(
        context.l10n.landPriceTaka(words),
        style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
      ),
    );
  }
}
