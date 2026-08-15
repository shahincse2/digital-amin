import 'package:flutter/material.dart';

import '../../../../../../app/app_colors.dart';
import '../../../calculator/models/calculation_result.dart';
import '../../../calculator/models/measurement_method.dart';
import 'add_plot_summary_row.dart';

class AddPlotCalculationSummary extends StatelessWidget {
  const AddPlotCalculationSummary({
    super.key,
    required this.result,
    required this.method,
  });

  final CalculationResult result;
  final MeasurementMethod? method;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primaryColor.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'হিসাবের ফলাফল',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          if (method != null)
            AddPlotSummaryRow(title: 'পরিমাপের মাধ্যম', value: method!.label),

          AddPlotSummaryRow(
            title: 'বর্গফুট',
            value: _format(result.squareFeet),
          ),

          AddPlotSummaryRow(title: 'বিঘা', value: _format(result.bigha)),

          AddPlotSummaryRow(title: 'কাঠা', value: _format(result.katha)),

          AddPlotSummaryRow(title: 'শতক', value: _format(result.shotok)),
        ],
      ),
    );
  }

  String _format(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }

    return value.toStringAsFixed(3);
  }
}
