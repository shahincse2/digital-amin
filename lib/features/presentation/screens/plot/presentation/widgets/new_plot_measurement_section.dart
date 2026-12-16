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
        const Text(
          'জমির পরিমাপ',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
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
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.calculate_outlined,
                    size: 32,
                    color: AppColors.primaryColor,
                  ),
                  SizedBox(height: 8),
                  Text('ক্যালকুলেটর দিয়ে যুক্ত করুন'),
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
              const Expanded(
                child: Text(
                  'পরিমাপের ফলাফল',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),

              TextButton(onPressed: onEdit, child: const Text('পরিবর্তন')),
            ],
          ),

          const SizedBox(height: 8),

          Text(
            'পদ্ধতি: '
            '${draft.measurementMethod?.label ?? '-'}',
          ),

          const SizedBox(height: 6),

          Text(
            '${NumberFormatter.shotok(result.shotok)} শতক',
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
