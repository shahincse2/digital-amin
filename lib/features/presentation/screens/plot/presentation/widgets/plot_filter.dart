import 'package:digital_amin/l10n/app_localizations.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/material.dart';

import '../../../../../../shared/widgets/choice_button.dart';
import '../providers/plot_search_state.dart';

/// সব / যাচাইকৃত / অসম্পূর্ণ ফিল্টার বাটন, সাথে প্রতিটির সংখ্যা।
class PlotFilterRow extends StatelessWidget {
  const PlotFilterRow({
    super.key,
    required this.selected,
    required this.counts,
    required this.onChanged,
  });

  final PlotFilter selected;

  /// প্রতিটি ফিল্টারে কয়টি প্লট আছে।
  final Map<PlotFilter, int> counts;
  final ValueChanged<PlotFilter> onChanged;

  static String _label(AppLocalizations l10n, PlotFilter filter) =>
      switch (filter) {
        PlotFilter.all => l10n.commonAll,
        PlotFilter.complete => l10n.plotComplete,
        PlotFilter.incomplete => l10n.plotIncomplete,
      };

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final filter in PlotFilter.values)
          ChoiceButton(
            label: '${_label(context.l10n, filter)} (${counts[filter] ?? 0})'
                .localized,
            selected: filter == selected,
            onTap: () => onChanged(filter),
          ),
      ],
    );
  }
}
