import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../app/app_scaffold.dart';
import '../../../../../../shared/widgets/app_bar_widget.dart';
import '../providers/history_providers.dart';
import '../utils/history_text.dart';
import '../widgets/history_filter.dart';
import '../widgets/measurement_history_card.dart';
import 'history_details_screen.dart';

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
              title: context.l10n.historyTitle,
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
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => HistoryDetailsScreen(item: item),
                  ),
                ),
                onFavoriteTap: () =>
                    ref.read(historyProvider.notifier).toggleFavorite(item.id),
              ),
            ),
      ],
    );
  }
}

class _DateHeader extends StatelessWidget {
  const _DateHeader({required this.date});

  final DateTime? date;

  @override
  Widget build(BuildContext context) {
    final value = date;
    if (value == null) return const SizedBox.shrink();

    return Text(
      HistoryText.date(context.l10n, value),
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
    return Padding(
      padding: const EdgeInsets.only(top: 80),
      child: Column(
        children: [
          const Icon(Icons.history, size: 54, color: AppColors.emptyIconColor),
          const SizedBox(height: 12),
          Text(
            context.l10n.historyEmpty,
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
