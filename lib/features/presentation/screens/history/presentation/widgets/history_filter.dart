import 'package:flutter/material.dart';

import '../../../../../../shared/widgets/choice_button.dart';
import '../models/history_filter.dart';

class HistoryFilterWidget extends StatelessWidget {
  const HistoryFilterWidget({
    super.key,
    required this.selectedFilter,
    required this.onChanged,
  });

  final HistoryFilter selectedFilter;
  final ValueChanged<HistoryFilter> onChanged;

  static String _label(HistoryFilter filter) => switch (filter) {
    HistoryFilter.all => 'সব',
    HistoryFilter.linked => 'যুক্ত',
    HistoryFilter.notLinked => 'যুক্ত করা হয়নি',
  };

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final filter in HistoryFilter.values)
          ChoiceButton(
            label: _label(filter),
            selected: filter == selectedFilter,
            onTap: () => onChanged(filter),
          ),
      ],
    );
  }
}
