import 'package:digital_amin/shared/utils/number_formatter.dart';
import 'package:flutter/material.dart';
import 'package:digital_amin/app/app_colors.dart';

import '../../domain/entities/plot.dart';
import '../utils/plot_detail_text.dart';
import 'plot_detail_section.dart';

/// হিসাবের ফলাফল: বর্গফুট, বিঘা, কাঠা ও শতক।
class PlotCalculationResult extends StatelessWidget {
  const PlotCalculationResult({super.key, required this.plot});

  final Plot plot;

  @override
  Widget build(BuildContext context) {
    final result = plot.calculationResult;

    if (result == null) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 10),
        child: Text(
          'হিসাবের ফলাফল পাওয়া যায়নি।',
          style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
        ),
      );
    }

    return Column(
      children: [
        PlotResultRow(
          label: 'বর্গফুট',
          value: PlotDetailText.number(result.squareFeet),
        ),
        const PlotDetailDivider(),
        PlotResultRow(
          label: 'বিঘা',
          value: PlotDetailText.number(result.bigha),
        ),
        const PlotDetailDivider(),
        PlotResultRow(
          label: 'কাঠা',
          value: PlotDetailText.number(result.katha),
        ),
        const PlotDetailDivider(),
        PlotResultRow(
          label: 'শতক',
          value: NumberFormatter.shotok(result.shotok),
          highlight: true,
        ),
      ],
    );
  }
}
