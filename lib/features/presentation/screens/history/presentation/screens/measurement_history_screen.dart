import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../app/app_scaffold.dart';
import '../../../../../../shared/widgets/app_bar_widget.dart';
import '../providers/measurement_history_provider.dart';
import '../widgets/history_filter.dart';
import '../widgets/measurement_history_card.dart';

class MeasurementHistoryScreen
    extends StatelessWidget {
  const MeasurementHistoryScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const _MeasurementHistoryView();
  }
}

class _MeasurementHistoryView
    extends StatelessWidget {
  const _MeasurementHistoryView();

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppBarWidget(
              leadingIcon:
              Icons.arrow_back_ios_new_outlined,
              onLeadingPressed:
              Navigator.of(context).pop,
              title: 'পরিমাপের ইতিহাস',
            ),

            Expanded(
              child: Consumer<
                  MeasurementHistoryProvider>(
                builder: (
                    context,
                    provider,
                    child,
                    ) {
                  if (provider.isLoading) {
                    return const Center(
                      child:
                      CircularProgressIndicator(),
                    );
                  }

                  return _HistoryContent(
                    provider: provider,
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

class _HistoryContent
    extends StatelessWidget {
  const _HistoryContent({
    required this.provider,
  });

  final MeasurementHistoryProvider provider;

  @override
  Widget build(BuildContext context) {
    final history =
        provider.filteredHistory;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        16,
        12,
        16,
        24,
      ),
      children: [
        HistoryFilterWidget(
          selectedFilter:
          provider.selectedFilter,
          onChanged:
          provider.changeFilter,
        ),

        const SizedBox(height: 16),

        _DateHeader(
          date: history.isEmpty
              ? null
              : history.first.createdAt,
        ),

        const SizedBox(height: 8),

        if (history.isEmpty)
          const _EmptyHistory()
        else
          ...history.map(
                (item) {
              return Padding(
                padding:
                const EdgeInsets.only(
                  bottom: 10,
                ),
                child:
                MeasurementHistoryCard(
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
          ),
      ],
    );
  }
}

class _DateHeader
    extends StatelessWidget {
  const _DateHeader({
    required this.date,
  });

  final DateTime? date;

  @override
  Widget build(BuildContext context) {
    if (date == null) {
      return const SizedBox.shrink();
    }

    return Text(
      _formatDate(date!),
      style: const TextStyle(
        fontSize: 13,
        color: Colors.blueGrey,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'জানুয়ারি',
      'ফেব্রুয়ারি',
      'মার্চ',
      'এপ্রিল',
      'মে',
      'জুন',
      'জুলাই',
      'আগস্ট',
      'সেপ্টেম্বর',
      'অক্টোবর',
      'নভেম্বর',
      'ডিসেম্বর',
    ];

    return '${months[date.month - 1]}, '
        '${date.day}';
  }
}

class _EmptyHistory
    extends StatelessWidget {
  const _EmptyHistory();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 80,
      ),
      child: Column(
        children: [
          Icon(
            Icons.history,
            size: 54,
            color: Colors.blueGrey.shade200,
          ),

          const SizedBox(height: 12),

          const Text(
            'কোনো পরিমাপের ইতিহাস নেই',
            style: TextStyle(
              fontSize: 16,
              color: Colors.blueGrey,
            ),
          ),
        ],
      ),
    );
  }
}