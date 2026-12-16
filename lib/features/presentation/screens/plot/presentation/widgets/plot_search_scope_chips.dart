import 'package:digital_amin/app/app_colors.dart';
import 'package:flutter/material.dart';

import '../providers/plot_search_state.dart';

/// সার্চ কোন তথ্যে হবে তা বাছার চিপ: সব, দাগ, খতিয়ান, জে.এল., মৌজা, মালিক।
class PlotSearchScopeChips extends StatelessWidget {
  const PlotSearchScopeChips({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final PlotSearchField selected;
  final ValueChanged<PlotSearchField> onChanged;

  /// এই তথ্যে সার্চে শুধু সংখ্যা লেখা যায় কিনা।
  static bool isNumeric(PlotSearchField field) =>
      field == PlotSearchField.dag ||
      field == PlotSearchField.khatian ||
      field == PlotSearchField.jl;

  /// সার্চ ঘরের হিন্ট।
  static String hintOf(PlotSearchField field) => switch (field) {
        PlotSearchField.all => 'দাগ, খতিয়ান, মৌজা বা মালিক',
        PlotSearchField.dag => 'দাগ নম্বর লিখুন',
        PlotSearchField.khatian => 'খতিয়ান নম্বর লিখুন',
        PlotSearchField.jl => 'জে.এল. নম্বর লিখুন',
        PlotSearchField.mouza => 'মৌজার নাম লিখুন',
        PlotSearchField.owner => 'মালিকের নাম লিখুন',
      };

  static String _label(PlotSearchField field) => switch (field) {
        PlotSearchField.all => 'সব',
        PlotSearchField.dag => 'দাগ',
        PlotSearchField.khatian => 'খতিয়ান',
        PlotSearchField.jl => 'জে.এল.',
        PlotSearchField.mouza => 'মৌজা',
        PlotSearchField.owner => 'মালিক',
      };

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final field in PlotSearchField.values)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(_label(field)),
                selected: field == selected,
                showCheckmark: false,
                selectedColor: AppColors.primaryColor,
                labelStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: field == selected ? AppColors.whiteColor : AppColors.textSecondary,
                ),
                onSelected: (_) => onChanged(field),
              ),
            ),
        ],
      ),
    );
  }
}
