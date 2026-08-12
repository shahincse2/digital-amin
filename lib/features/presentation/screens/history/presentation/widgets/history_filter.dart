import 'package:flutter/material.dart';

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
    return Row(
      children: [
        Expanded(
          child: _FilterButton(
            label: 'সব',
            selected:
            selectedFilter == HistoryFilter.all,
            onTap: () {
              onChanged(HistoryFilter.all);
            },
          ),
        ),

        const SizedBox(width: 8),

        Expanded(
          child: _FilterButton(
            label: 'যুক্ত',
            selected:
            selectedFilter == HistoryFilter.linked,
            onTap: () {
              onChanged(HistoryFilter.linked);
            },
          ),
        ),

        const SizedBox(width: 8),

        Expanded(
          child: _FilterButton(
            label: 'যুক্ত করা হয়নি',
            selected:
            selectedFilter ==
                HistoryFilter.notLinked,
            onTap: () {
              onChanged(
                HistoryFilter.notLinked,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _FilterButton extends StatelessWidget {
  const _FilterButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          backgroundColor: selected
              ? const Color(0xFF195B4B)
              : Colors.transparent,
          foregroundColor: selected
              ? Colors.white
              : Colors.blueGrey,
          side: BorderSide(
            color: selected
                ? const Color(0xFF195B4B)
                : Colors.grey.shade400,
          ),
          shape: RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(24),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 8,
          ),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}