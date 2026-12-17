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

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final filter in HistoryFilter.values)
          ChoiceButton(
            label: filter.label,
            selected: filter == selectedFilter,
            onTap: () => onChanged(filter),
          ),
      ],
    );
  }
}
