import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digital_amin/app/app_colors.dart';

import '../../../../../../app/app_scaffold.dart';
import '../../../../../../shared/widgets/app_bar_widget.dart';
import '../providers/history_providers.dart';
import '../widgets/measurement_history_card.dart';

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
              title: 'পছন্দের তালিকা',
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
                                onTap: () {
                                  // TODO: History details
                                },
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
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.star_border_outlined,
              size: 56,
              color: AppColors.emptyIconColor,
            ),
            SizedBox(height: 12),
            Text(
              'কোনো পছন্দের পরিমাপ নেই',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 6),
            Text(
              'ইতিহাস থেকে পছন্দের পরিমাপগুলো এখানে দেখতে পাবেন।',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
