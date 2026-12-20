import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/l10n/app_localizations.dart';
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
  static String hintOf(AppLocalizations l10n, PlotSearchField field) =>
      switch (field) {
        PlotSearchField.all => l10n.searchHintAll,
        PlotSearchField.dag => l10n.searchHintDag,
        PlotSearchField.khatian => l10n.searchHintKhatian,
        PlotSearchField.jl => l10n.searchHintJl,
        PlotSearchField.mouza => l10n.searchHintMouza,
        PlotSearchField.owner => l10n.searchHintOwner,
      };

  static String _label(AppLocalizations l10n, PlotSearchField field) =>
      switch (field) {
        PlotSearchField.all => l10n.commonAll,
        PlotSearchField.dag => l10n.scopeDag,
        PlotSearchField.khatian => l10n.scopeKhatian,
        PlotSearchField.jl => l10n.scopeJl,
        PlotSearchField.mouza => l10n.scopeMouza,
        PlotSearchField.owner => l10n.scopeOwner,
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
                label: Text(_label(context.l10n, field)),
                selected: field == selected,
                showCheckmark: false,
                selectedColor: AppColors.primaryColor,
                labelStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: field == selected
                      ? AppColors.whiteColor
                      : AppColors.textSecondary,
                ),
                onSelected: (_) => onChanged(field),
              ),
            ),
        ],
      ),
    );
  }
}
