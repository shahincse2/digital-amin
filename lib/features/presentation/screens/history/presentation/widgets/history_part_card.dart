import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/decimal_text.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/material.dart';

import '../../../calculator/models/land_shape.dart';

/// একটি অংশের আকৃতি, ক্ষেত্রফল, ত্রিভুজ-ভাগ ও দেওয়া মাপ।
class HistoryPartCard extends StatelessWidget {
  const HistoryPartCard({
    super.key,
    required this.number,
    required this.shape,
    required this.squareFeet,
    required this.triangleAreas,
    required this.inputLines,
  });

  /// ক্রমিক নম্বর (১ থেকে)।
  final int number;
  final LandShape shape;
  final double squareFeet;

  /// অনিয়মিত জমির ত্রিভুজ-ভাগ; একটিই ত্রিভুজ হলে ফাঁকা।
  final List<double> triangleAreas;

  /// দেওয়া মাপের লাইন (ভাগ অনুযায়ী; দেখুন `ShareInputLines`)।
  final List<List<String>> inputLines;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lines = [for (final section in inputLines) ...section];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.resultPart('$number'.localized, shape.label),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 2),
          Text(
            l10n.squareFeetAmount(DecimalText.trimmed(squareFeet).localized),
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryColor,
            ),
          ),
          for (var i = 0; i < triangleAreas.length; i++)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                l10n.resultTriangle(
                  '${i + 1}'.localized,
                  DecimalText.trimmed(triangleAreas[i]).localized,
                ),
                style: const TextStyle(fontSize: 15),
              ),
            ),
          if (lines.isNotEmpty) ...[
            const SizedBox(height: 8),
            for (final line in lines)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  line,
                  style: const TextStyle(
                    fontSize: 15,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}
