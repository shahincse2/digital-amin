import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:flutter/material.dart';

/// ফুট / গুনিয়া / নল বাছাইয়ের চিপ।
class CalculatorMethodSelector extends StatelessWidget {
  const CalculatorMethodSelector({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final MeasurementMethod selected;
  final ValueChanged<MeasurementMethod> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final method in MeasurementMethod.values)
            Padding(
              padding: const EdgeInsets.only(right: 4),
              child: ChoiceChip(
                selected: method == selected,
                selectedColor: AppColors.primaryColor,
                showCheckmark: false,
                labelStyle: TextStyle(
                  color: method == selected
                      ? AppColors.whiteColor
                      : AppColors.blackColor,
                ),
                label: Text(method.label),
                onSelected: (value) {
                  if (value) onSelected(method);
                },
              ),
            ),
        ],
      ),
    );
  }
}
