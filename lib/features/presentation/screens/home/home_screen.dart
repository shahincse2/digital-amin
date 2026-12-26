import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/shared/presentation/providers/main_nav_providers.dart';
import 'package:digital_amin/shared/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digital_amin/app/app_colors.dart';

import '../../../../app/app_scaffold.dart';
import '../converter/providers/converter_mode_provider.dart';
import '../history/presentation/providers/history_providers.dart';
import '../history/presentation/screens/history_details_screen.dart';
import '../history/presentation/screens/measurement_history_screen.dart';
import '../history/presentation/widgets/measurement_history_card.dart';
import 'widgets/home_action_grid.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nav = ref.read(mainNavIndexProvider.notifier);

    void openHistory() => Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const MeasurementHistoryScreen()),
    );

    return AppScaffold(
      body: Column(
        children: [
          AppBarWidget(title: context.l10n.appName, centerTitle: true),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              children: [
                Text(
                  context.l10n.homeTagline,
                  style: const TextStyle(
                    fontSize: 16,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 14),
                HomeActionGrid(
                  onCalculate: () => nav.changeIndex(2),
                  onPlots: () => nav.changeIndex(3),
                  onConvert: () {
                    ref
                        .read(converterModeProvider.notifier)
                        .select(ConverterMode.convert);
                    nav.changeIndex(1);
                  },
                  onHistory: openHistory,
                  onPrice: () {
                    ref
                        .read(converterModeProvider.notifier)
                        .select(ConverterMode.price);
                    nav.changeIndex(1);
                  },
                ),
                const SizedBox(height: 24),
                _SectionHeader(onSeeAll: openHistory),
                const SizedBox(height: 8),
                const _RecentList(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.onSeeAll});

  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            context.l10n.recentCalculations,
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
        ),
        TextButton(
          onPressed: onSeeAll,
          child: Text(
            context.l10n.seeAll,
            style: const TextStyle(fontSize: 15),
          ),
        ),
      ],
    );
  }
}

class _RecentList extends ConsumerWidget {
  const _RecentList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(historyProvider).isLoading) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    final recent = ref.watch(recentHistoryProvider);

    if (recent.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Column(
          children: [
            Text(
              context.l10n.noRecentCalculations,
              style: const TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              context.l10n.noRecentCalculationsHint,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        for (final item in recent)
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
