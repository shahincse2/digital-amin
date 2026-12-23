import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/shared/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../app/app_scaffold.dart';
import '../providers/plot_providers.dart';
import '../providers/plot_search_state.dart';
import '../widgets/plot_filter.dart';
import '../widgets/plot_list.dart';
import '../widgets/plot_search_field.dart';
import '../widgets/plot_search_scope_chips.dart';
import 'new_plot_screen.dart';

class PlotRecordScreen extends ConsumerWidget {
  const PlotRecordScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plots = ref.watch(plotsProvider);

    return AppScaffold(
      body: Column(
        children: [
          AppBarWidget(
            title: context.l10n.plotRecords,
            centerTitle: true,
            actionIcon: Icons.add,
            onActionPressed: () => _openNewPlot(context),
          ),
          Expanded(
            child: plots.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, _) =>
                  _LoadError(onRetry: () => ref.invalidate(plotsProvider)),
              data: (_) => _Content(onAdd: () => _openNewPlot(context)),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _openNewPlot(BuildContext context) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute<void>(builder: (_) => const NewPlotScreen()),
    );
  }
}

class _Content extends ConsumerWidget {
  const _Content({required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final search = ref.watch(plotSearchProvider);
    final notifier = ref.read(plotSearchProvider.notifier);
    final counts = {
      for (final filter in PlotFilter.values)
        filter: ref.watch(plotCountProvider(filter)),
    };

    return Column(
      children: [
        const SizedBox(height: 16),
        _padded(
          PlotSearchBox(
            value: search.query,
            hint: PlotSearchScopeChips.hintOf(context.l10n, search.field),
            numeric: PlotSearchScopeChips.isNumeric(search.field),
            allowSlash:
                search.field == PlotSearchField.dag ||
                search.field == PlotSearchField.khatian,
            onChanged: notifier.setQuery,
            onClear: notifier.clearQuery,
          ),
        ),
        const SizedBox(height: 10),
        _padded(
          PlotSearchScopeChips(
            selected: search.field,
            onChanged: notifier.setField,
          ),
        ),
        const SizedBox(height: 10),
        _padded(
          PlotFilterRow(
            selected: search.filter,
            counts: counts,
            onChanged: notifier.setFilter,
          ),
        ),
        const SizedBox(height: 14),
        Expanded(
          child: PlotList(
            plots: ref.watch(visiblePlotsProvider),
            isSearching: search.isActive,
            onAdd: onAdd,
          ),
        ),
      ],
    );
  }

  Widget _padded(Widget child) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: child,
    );
  }
}

class _LoadError extends StatelessWidget {
  const _LoadError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(context.l10n.plotLoadFailed),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: onRetry,
            child: Text(context.l10n.commonRetry),
          ),
        ],
      ),
    );
  }
}
