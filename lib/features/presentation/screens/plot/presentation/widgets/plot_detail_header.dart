import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/shared/utils/number_formatter.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/plot.dart';
import '../utils/plot_detail_text.dart';

/// বিস্তারিত পাতার উপরের বড় কার্ড: দাগ নং, ঠিকানা, মোট শতক।
class PlotDetailHeader extends StatelessWidget {
  const PlotDetailHeader({super.key, required this.plot});

  final Plot plot;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withValues(alpha: 0.10),
              shape: BoxShape.circle,
            ),
            child: const ExcludeSemantics(
              child: Icon(
                Icons.landscape_outlined,
                color: AppColors.primaryColor,
                size: 28,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            context.l10n.plotDag(plot.dagNumber.localized),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.blackColor,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            PlotDetailText.location(plot).localized,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              context.l10n.shotokAmount(NumberFormatter.shotok(plot.shotok)),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
