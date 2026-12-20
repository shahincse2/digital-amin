import 'package:digital_amin/core/clock/clock_provider.dart';
import 'package:digital_amin/l10n/app_localizations.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/shared/utils/number_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../app/app_colors.dart';
import '../../domain/entities/plot.dart';
import '../utils/mouza_label.dart';

class PlotRecordCard extends ConsumerWidget {
  const PlotRecordCard({super.key, required this.plot, required this.onTap});

  final Plot plot;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.watch(clockProvider)();
    final isVerified = _isVerified;

    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
        decoration: BoxDecoration(
          color: AppColors.cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.borderColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // =====================================
            // Top Row
            // =====================================
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.plotDag(plot.dagNumber.localized),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.blackColor,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        _locationText(context.l10n),
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                // =================================
                // Status
                // =================================
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: isVerified
                        ? AppColors.successBackground
                        : AppColors.warningBackground,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isVerified
                            ? Icons.check_circle_outline
                            : Icons.info_outline,
                        size: 14,
                        color: isVerified
                            ? AppColors.successColor
                            : AppColors.warningColor,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        isVerified
                            ? context.l10n.plotVerified
                            : context.l10n.plotIncomplete,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: isVerified
                              ? AppColors.successColor
                              : AppColors.warningColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // =====================================
            // Date + Shotok
            // =====================================
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Text(
                    _formatDate(context.l10n, now),
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),

                Text(
                  context.l10n.shotokAmount(
                    NumberFormatter.shotok(plot.shotok),
                  ),
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // =========================================
  // Verified
  // =========================================

  bool get _isVerified {
    return plot.calculationResult != null &&
        plot.division.trim().isNotEmpty &&
        plot.district.trim().isNotEmpty &&
        plot.upazila.trim().isNotEmpty &&
        plot.union.trim().isNotEmpty &&
        plot.mouza.trim().isNotEmpty &&
        plot.jlNumber.trim().isNotEmpty &&
        plot.dagNumber.trim().isNotEmpty;
  }

  // =========================================
  // Location
  // =========================================

  String _locationText(AppLocalizations l10n) {
    final parts = <String>[];

    if (plot.mouza.trim().isNotEmpty) {
      parts.add(mouzaLabel(plot.mouza));
    }

    if (plot.khatianNumber != null && plot.khatianNumber!.trim().isNotEmpty) {
      parts.add(l10n.plotKhatian('${plot.khatianNumber}'.localized));
    }

    return parts.isEmpty ? l10n.plotNoAddress : parts.join(' • ');
  }

  // =========================================
  // Date
  // =========================================

  String _formatDate(AppLocalizations l10n, DateTime now) {
    final difference = now.difference(plot.createdAt);

    if (difference.inMinutes < 1) {
      return l10n.timeJustNow;
    }

    if (difference.inHours < 1) {
      return l10n.timeMinutesAgo(difference.inMinutes);
    }

    if (difference.inDays < 1) {
      return l10n.timeHoursAgo(difference.inHours);
    }

    if (difference.inDays < 7) {
      return l10n.timeDaysAgo(difference.inDays);
    }

    final day = plot.createdAt.day.toString().padLeft(2, '0');

    final month = plot.createdAt.month.toString().padLeft(2, '0');

    final year = plot.createdAt.year;

    return '$day/$month/$year'.localized;
  }
}
