import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digital_amin/app/app_colors.dart';

import '../../../../../../app/app_scaffold.dart';
import '../../../../../../shared/widgets/app_bar_widget.dart';
import '../providers/history_providers.dart';
import '../widgets/history_filter.dart';
import '../widgets/measurement_history_card.dart';

class MeasurementHistoryScreen extends ConsumerWidget {
  const MeasurementHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = ref.watch(historyProvider).isLoading;

    return AppScaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppBarWidget(
              leadingIcon: Icons.arrow_back_ios_new_outlined,
              onLeadingPressed: Navigator.of(context).pop,
              title: 'পরিমাপের ইতিহাস',
            ),
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : const _HistoryContent(),
            ),
          ],
        ),
      ),
    );
  }
}

class _HistoryContent extends ConsumerWidget {
  const _HistoryContent();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(filteredHistoryProvider);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        HistoryFilterWidget(
          selectedFilter: ref.watch(historyFilterProvider),
          onChanged: ref.read(historyFilterProvider.notifier).select,
        ),
        const SizedBox(height: 16),
        _DateHeader(date: history.isEmpty ? null : history.first.createdAt),
        const SizedBox(height: 8),
        if (history.isEmpty)
          const _EmptyHistory()
        else
          for (final item in history)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: MeasurementHistoryCard(
                item: item,
                onTap: () {
                  // TODO: History details
                },
                onFavoriteTap: () => ref
                    .read(historyProvider.notifier)
                    .toggleFavorite(item.id),
              ),
            ),
      ],
    );
  }
}

class _DateHeader extends StatelessWidget {
  const _DateHeader({required this.date});

  final DateTime? date;

  static const _months = [
    'জানুয়ারি', 'ফেব্রুয়ারি', 'মার্চ', 'এপ্রিল', 'মে', 'জুন',
    'জুলাই', 'আগস্ট', 'সেপ্টেম্বর', 'অক্টোবর', 'নভেম্বর', 'ডিসেম্বর',
  ];

  @override
  Widget build(BuildContext context) {
    final value = date;
    if (value == null) return const SizedBox.shrink();

    return Text(
      '${_months[value.month - 1]}, ${value.day}'.localized,
      style: const TextStyle(
        fontSize: 15,
        color: AppColors.textSecondary,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

class _EmptyHistory extends StatelessWidget {
  const _EmptyHistory();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(top: 80),
      child: Column(
        children: [
          Icon(Icons.history, size: 54, color: AppColors.emptyIconColor),
          SizedBox(height: 12),
          Text(
            'কোনো পরিমাপের ইতিহাস নেই',
            style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
