import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';

import '../../../../../app/app_colors.dart';
import '../models/calculation_result.dart';
import '../utils/measurement_formatter.dart';

class ResultSummaryCard extends StatelessWidget {
  const ResultSummaryCard({
    super.key,
    required this.result,
  });

  final CalculationResult result;

  Widget _resultRow({
    required String title,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 7,
      ),
      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              color: AppColors.blackColor,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final squareFeet =
    MeasurementFormatter.formatNumber(
      result.squareFeet,
    );

    final bigha =
    MeasurementFormatter.formatNumber(
      result.bigha,
    );

    final katha =
    MeasurementFormatter.formatNumber(
      result.katha,
    );

    final shotok =
    MeasurementFormatter.formatNumber(
      result.shotok,
    );

    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        Text(
          l10n.summaryTitle,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.blackColor,
          ),
        ),

        const SizedBox(height: 8),

        Card(
          elevation: 1,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 10,
            ),
            child: Column(
              children: [
                _resultRow(
                  title: l10n.summaryTotalSquareFeet,
                  value: l10n.squareFeetAmount(squareFeet),
                ),

                _resultRow(
                  title: l10n.summaryBigha,
                  value: l10n.bighaAmount(bigha),
                ),

                _resultRow(
                  title: l10n.summaryKatha,
                  value: l10n.kathaAmount(katha),
                ),

                _resultRow(
                  title: l10n.summaryShotok,
                  value: l10n.shotokAmount(shotok),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 14),

        // =========================
        // Main Result
        // =========================

        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            vertical: 20,
            horizontal: 16,
          ),
          decoration: BoxDecoration(
            color: AppColors.primaryColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Text(
                l10n.summaryTotalLand,
                style: const TextStyle(
                  fontSize: 15,
                  color: AppColors.onPrimaryMuted,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                l10n.shotokAmount(shotok),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: AppColors.whiteColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}