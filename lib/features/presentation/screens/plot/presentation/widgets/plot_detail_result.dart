import 'package:digital_amin/core/l10n/l10n_context.dart';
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
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Text(
          context.l10n.plotResultMissing,
          style: const TextStyle(fontSize: 16, color: AppColors.textSecondary),
        ),
      );
    }

    return Column(
      children: [
        PlotResultRow(
          label: context.l10n.unitSquareFeet,
          value: PlotDetailText.number(result.squareFeet),
        ),
        const PlotDetailDivider(),
        PlotResultRow(
          label: context.l10n.summaryBigha,
          value: PlotDetailText.number(result.bigha),
        ),
        const PlotDetailDivider(),
        PlotResultRow(
          label: context.l10n.summaryKatha,
          value: PlotDetailText.number(result.katha),
        ),
        const PlotDetailDivider(),
        PlotResultRow(
          label: context.l10n.summaryShotok,
          value: NumberFormatter.shotok(result.shotok),
          highlight: true,
        ),
      ],
    );
  }
}
