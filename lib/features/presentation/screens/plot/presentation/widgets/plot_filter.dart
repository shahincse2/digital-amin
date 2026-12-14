import 'package:digital_amin/app/app_colors.dart';
import 'package:flutter/material.dart';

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

  static String _label(PlotFilter filter) => switch (filter) {
        PlotFilter.all => 'সব',
        PlotFilter.verified => 'যাচাইকৃত',
        PlotFilter.incomplete => 'অসম্পূর্ণ',
      };

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final filter in PlotFilter.values) ...[
          if (filter != PlotFilter.all) const SizedBox(width: 8),
          Expanded(child: _button(filter)),
        ],
      ],
    );
  }

  Widget _button(PlotFilter filter) {
    final isSelected = filter == selected;

    return SizedBox(
      height: 40,
      child: OutlinedButton(
        onPressed: () => onChanged(filter),
        style: OutlinedButton.styleFrom(
          backgroundColor:
              isSelected ? AppColors.primaryColor : Colors.transparent,
          foregroundColor: isSelected ? Colors.white : Colors.blueGrey,
          side: BorderSide(
            color: isSelected ? AppColors.primaryColor : Colors.grey.shade300,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 8),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            '${_label(filter)} (${counts[filter] ?? 0})',
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }
}
