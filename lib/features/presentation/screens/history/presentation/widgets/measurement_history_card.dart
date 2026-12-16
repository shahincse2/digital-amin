import 'package:digital_amin/core/utils/decimal_text.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/material.dart';

import '../../../../../../app/app_colors.dart';
import '../../../calculator/models/measurement_method.dart';
import '../../domain/entities/measurement_history.dart';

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
                    _title(),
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
                  '${DecimalText.trimmed(item.shotok)} শতক'.localized,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),

                const SizedBox(height: 2),

                IconButton(
                  tooltip: item.isFavorite
                      ? 'পছন্দের তালিকা থেকে সরান'
                      : 'পছন্দের তালিকায় রাখুন',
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

  String _title() {
    switch (item.method) {
      case MeasurementMethod.feet:
        return 'ফুট স্কেল - ${_formatTime()}';

      case MeasurementMethod.guniya:
        return 'গুনিয়া স্কেল - ${_formatTime()}';

      case MeasurementMethod.nol:
        return 'নল (৪ হাত) - ${_formatTime()}';
    }
  }

  String _formatTime() {
    final hour = item.createdAt.hour;
    final minute = item.createdAt.minute;

    final period = switch (hour) {
      >= 4 && < 12 => 'সকাল',
      >= 12 && < 15 => 'দুপুর',
      >= 15 && < 18 => 'বিকাল',
      >= 18 && < 20 => 'সন্ধ্যা',
      _ => 'রাত',
    };

    final displayHour = hour % 12 == 0 ? 12 : hour % 12;

    return '$period $displayHour:${minute.toString().padLeft(2, '0')}'.localized;
  }
}

/// কার্ডের নিচের লাইন: প্লটের সাথে যুক্ত থাকলে দাগ নম্বর, নইলে "যুক্ত করা হয়নি"।
class _LinkSubtitle extends StatelessWidget {
  const _LinkSubtitle({required this.item});

  final MeasurementHistory item;

  @override
  Widget build(BuildContext context) {
    if (!item.isLinked) {
      return const Text(
        'যুক্ত করা হয়নি',
        style: TextStyle(fontSize: 15, color: AppColors.textSecondary),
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
            'দাগ নং ${item.dagNumber}-এর সাথে যুক্ত'.localized,
            style: const TextStyle(fontSize: 15, color: AppColors.accentColor),
          ),
        ),
      ],
    );
  }
}
