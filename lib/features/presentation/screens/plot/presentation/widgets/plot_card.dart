import 'package:flutter/material.dart';

import '../../../../../../app/app_colors.dart';
import '../../domain/entities/plot.dart';

class PlotRecordCard extends StatelessWidget {
  const PlotRecordCard({super.key, required this.plot, required this.onTap});

  final Plot plot;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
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
          border: Border.all(color: Colors.grey.shade300),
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
                        'দাগ নং ${plot.dagNumber}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.blackColor,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        _locationText(),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.blueGrey,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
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
                        ? const Color(0xFFE5F5EF)
                        : const Color(0xFFFFF4D6),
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
                        color: isVerified ? Colors.teal : Colors.orange,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        isVerified ? 'যাচাইকৃত' : 'অসম্পূর্ণ',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: isVerified
                              ? Colors.teal.shade700
                              : Colors.orange.shade800,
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
                    _formatDate(),
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.blueGrey,
                    ),
                  ),
                ),

                Text(
                  '${_formatNumber(plot.shotok)} শতক',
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

  String _locationText() {
    final parts = <String>[];

    if (plot.mouza.trim().isNotEmpty) {
      parts.add('মৌজা ${plot.mouza}');
    }

    if (plot.khatianNumber != null && plot.khatianNumber!.trim().isNotEmpty) {
      parts.add('খতিয়ান ${plot.khatianNumber}');
    }

    return parts.isEmpty ? 'ঠিকানা দেওয়া হয়নি' : parts.join(' • ');
  }

  // =========================================
  // Date
  // =========================================

  String _formatDate() {
    final difference = DateTime.now().difference(plot.createdAt);

    if (difference.inMinutes < 1) {
      return 'এইমাত্র';
    }

    if (difference.inHours < 1) {
      return '${difference.inMinutes} মিনিট আগে';
    }

    if (difference.inDays < 1) {
      return '${difference.inHours} ঘণ্টা আগে';
    }

    if (difference.inDays < 7) {
      return '${difference.inDays} দিন আগে';
    }

    final day = plot.createdAt.day.toString().padLeft(2, '0');

    final month = plot.createdAt.month.toString().padLeft(2, '0');

    final year = plot.createdAt.year;

    return '$day/$month/$year';
  }

  // =========================================
  // Number
  // =========================================

  String _formatNumber(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }

    return value.toStringAsFixed(3).replaceFirst(RegExp(r'\.?0+$'), '');
  }
}
