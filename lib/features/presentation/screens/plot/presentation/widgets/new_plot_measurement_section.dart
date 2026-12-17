import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/shared/utils/number_formatter.dart';
import 'package:flutter/material.dart';

import '../../../../../../app/app_colors.dart';
import '../../../calculator/models/measurement_method.dart';
import '../../models/plot_draft.dart';

class NewPlotMeasurementSection extends StatelessWidget {
  const NewPlotMeasurementSection({
    super.key,
    required this.draft,
    required this.onAdd,
    required this.onEdit,
  });

  final PlotDraft? draft;
  final VoidCallback onAdd;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.formMeasureTitle,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),

        const SizedBox(height: 8),

        if (draft?.calculationResult == null)
          InkWell(
            onTap: onAdd,
            borderRadius: BorderRadius.circular(16),
            child: Container(
              height: 100,
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.borderColor),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.calculate_outlined,
                    size: 32,
                    color: AppColors.primaryColor,
                  ),
                  const SizedBox(height: 8),
                  Text(context.l10n.formAddViaCalculator),
                ],
              ),
            ),
          )
        else
          _CalculationSummary(draft: draft!, onEdit: onEdit),
      ],
    );
  }
}

class _CalculationSummary extends StatelessWidget {
  const _CalculationSummary({required this.draft, required this.onEdit});

  final PlotDraft draft;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final result = draft.calculationResult!;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceSubtle,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  context.l10n.formMeasureResult,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),

              TextButton(
                onPressed: onEdit,
                child: Text(context.l10n.formChange),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Text(
            context.l10n.formMethod(draft.measurementMethod?.label ?? '-'),
          ),

          const SizedBox(height: 6),

          Text(
            context.l10n.shotokAmount(NumberFormatter.shotok(result.shotok)),
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
