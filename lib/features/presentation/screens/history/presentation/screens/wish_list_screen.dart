import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/shared/widgets/empty_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../app/app_scaffold.dart';
import '../../../../../../shared/widgets/app_bar_widget.dart';
import '../providers/history_providers.dart';
import '../widgets/measurement_history_card.dart';
import 'history_details_screen.dart';

class WishListScreen extends ConsumerWidget {
  const WishListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(historyProvider);
    final favorites = ref.watch(favoriteHistoryProvider);

    return AppScaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppBarWidget(
              leadingIcon: Icons.arrow_back_ios_new_outlined,
              onLeadingPressed: () => Navigator.pop(context),
              title: context.l10n.favoritesTitle,
            ),
            Expanded(
              child: history.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : favorites.isEmpty
                  ? const _EmptyWishList()
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                      itemCount: favorites.length,
                      itemBuilder: (context, index) {
                        final item = favorites[index];

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: MeasurementHistoryCard(
                            item: item,
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) =>
                                    HistoryDetailsScreen(item: item),
                              ),
                            ),
                            onFavoriteTap: () => ref
                                .read(historyProvider.notifier)
                                .toggleFavorite(item.id),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyWishList extends StatelessWidget {
  const _EmptyWishList();

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: Icons.star_border_outlined,
      title: context.l10n.favoritesEmpty,
      hint: context.l10n.favoritesEmptyHint,
    );
  }
}
