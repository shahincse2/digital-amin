import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/measurement_history_provider.dart';
import 'measurement_history_card.dart';

class RecentHistorySection extends StatelessWidget {
  const RecentHistorySection({
    super.key,
    required this.onSeeAll,
  });

  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Consumer<MeasurementHistoryProvider>(
      builder: (
          context,
          provider,
          child,
          ) {
        if (provider.isLoading) {
          return const _RecentHistoryLoading();
        }

        final history = provider.recentHistory;

        if (history.isEmpty) {
          return const _RecentHistoryEmpty();
        }

        return Column(
          children: history.map((item) {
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
          }).toList(),
        );
      },
    );
  }
}

class _RecentHistoryLoading
    extends StatelessWidget {
  const _RecentHistoryLoading();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(
        vertical: 24,
      ),
      child: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}

class _RecentHistoryEmpty
    extends StatelessWidget {
  const _RecentHistoryEmpty();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 28,
        horizontal: 16,
      ),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.history,
            size: 42,
            color: Colors.blueGrey.shade200,
          ),

          const SizedBox(height: 10),

          const Text(
            'এখনও কোনো হিসাব করা হয়নি',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Colors.blueGrey,
            ),
          ),

          const SizedBox(height: 4),

          const Text(
            'আপনার সাম্প্রতিক হিসাব এখানে দেখা যাবে।',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: Colors.blueGrey,
            ),
          ),
        ],
      ),
    );
  }
}