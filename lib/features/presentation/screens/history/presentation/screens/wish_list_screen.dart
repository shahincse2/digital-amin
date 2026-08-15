import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../app/app_scaffold.dart';
import '../../../../../../shared/widgets/app_bar_widget.dart';
import '../providers/measurement_history_provider.dart';
import '../widgets/measurement_history_card.dart';

class WishListScreen extends StatelessWidget {
  const WishListScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppBarWidget(
              leadingIcon: Icons.arrow_back_ios_new_outlined,
              onLeadingPressed: () {
                Navigator.pop(context);
              },
              title: 'পছন্দের তালিকা',
            ),

            Expanded(
              child: Consumer<MeasurementHistoryProvider>(
                builder: (
                    context,
                    provider,
                    child,
                    ) {
                  if (provider.isLoading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  final favorites =
                      provider.favoriteHistory;

                  if (favorites.isEmpty) {
                    return const _EmptyWishList();
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(
                      16,
                      12,
                      16,
                      24,
                    ),
                    itemCount: favorites.length,
                    itemBuilder: (
                        context,
                        index,
                        ) {
                      final item = favorites[index];

                      return Padding(
                        padding: const EdgeInsets.only(
                          bottom: 10,
                        ),
                        child: MeasurementHistoryCard(
                          item: item,
                          onTap: () {
                            // TODO:
                            // History details
                          },
                          onFavoriteTap: () {
                            provider.toggleFavorite(
                              item.id,
                            );
                          },
                        ),
                      );
                    },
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
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.star_border_outlined,
              size: 56,
              color: Colors.blueGrey.shade200,
            ),

            const SizedBox(height: 12),

            const Text(
              'কোনো পছন্দের পরিমাপ নেই',
              style: TextStyle(
                fontSize: 16,
                color: Colors.blueGrey,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'ইতিহাস থেকে পছন্দের পরিমাপগুলো এখানে দেখতে পাবেন।',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Colors.blueGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}