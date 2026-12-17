import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';
import 'package:digital_amin/app/app_colors.dart';

import '../../domain/entities/plot.dart';
import '../screens/plot_details_screen.dart';
import 'plot_record_card.dart';

/// প্লটের তালিকা; খালি হলে কারণ অনুযায়ী আলাদা বার্তা দেখায়।
class PlotList extends StatelessWidget {
  const PlotList({super.key, required this.plots, required this.isSearching});

  final List<Plot> plots;

  /// সার্চ বা ফিল্টার চালু থাকলে `true`।
  final bool isSearching;

  @override
  Widget build(BuildContext context) {
    if (plots.isEmpty) {
      return _Empty(isSearching: isSearching);
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      itemCount: plots.length,
      itemBuilder: (context, index) {
        final plot = plots[index];

        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: PlotRecordCard(
            plot: plot,
            onTap: () => Navigator.push<void>(
              context,
              MaterialPageRoute<void>(
                builder: (_) => PlotDetailsScreen(plot: plot),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.isSearching});

  final bool isSearching;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSearching ? Icons.search_off : Icons.landscape_outlined,
              size: 58,
              color: AppColors.emptyIconColor,
            ),
            const SizedBox(height: 12),
            Text(
              isSearching
                  ? context.l10n.plotListNoMatch
                  : context.l10n.plotListEmpty,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              isSearching
                  ? context.l10n.plotListNoMatchHint
                  : context.l10n.plotListEmptyHint,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
