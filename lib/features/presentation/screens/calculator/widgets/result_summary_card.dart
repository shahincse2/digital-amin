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
        const Text(
          'ফলাফল',
          style: TextStyle(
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
                  title: 'মোট বর্গফুট',
                  value: '$squareFeet বর্গফুট',
                ),

                _resultRow(
                  title: 'বিঘা',
                  value: '$bigha বিঘা',
                ),

                _resultRow(
                  title: 'কাঠা',
                  value: '$katha কাঠা',
                ),

                _resultRow(
                  title: 'শতক',
                  value: '$shotok শতক',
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
              const Text(
                'মোট জমি',
                style: TextStyle(
                  fontSize: 15,
                  color: AppColors.onPrimaryMuted,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                '$shotok শতক',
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