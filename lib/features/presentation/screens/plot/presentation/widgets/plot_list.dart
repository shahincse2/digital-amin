import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';
import 'package:digital_amin/shared/widgets/empty_state.dart';

import '../../domain/entities/plot.dart';
import '../screens/plot_details_screen.dart';
import 'plot_record_card.dart';

/// প্লটের তালিকা; খালি হলে কারণ অনুযায়ী আলাদা বার্তা দেখায়।
class PlotList extends StatelessWidget {
  const PlotList({
    super.key,
    required this.plots,
    required this.isSearching,
    required this.onAdd,
  });

  final List<Plot> plots;

  /// সার্চ বা ফিল্টার চালু থাকলে `true`।
  final bool isSearching;

  /// প্লট একদম না থাকলে "যুক্ত করুন" বাটনে চাপলে যা হবে।
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    if (plots.isEmpty) {
      return isSearching
          ? EmptyState(
              icon: Icons.search_off,
              title: context.l10n.plotListNoMatch,
              hint: context.l10n.plotListNoMatchHint,
            )
          : EmptyState(
              icon: Icons.landscape_outlined,
              title: context.l10n.plotListEmpty,
              hint: context.l10n.plotListEmptyHint,
              actionLabel: context.l10n.plotAddFirst,
              onAction: onAdd,
            );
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
