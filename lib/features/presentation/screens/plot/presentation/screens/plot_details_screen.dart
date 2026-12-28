import 'dart:async';

import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/app/app_scaffold.dart';
import 'package:digital_amin/shared/utils/app_snack_bar.dart';
import 'package:digital_amin/shared/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../history/presentation/providers/history_providers.dart';
import '../../domain/entities/plot.dart';
import '../../report/plot_share.dart';
import '../providers/plot_providers.dart';
import '../widgets/plot_detail_header.dart';
import '../widgets/plot_detail_info_sections.dart';
import '../widgets/plot_detail_result.dart';
import '../widgets/plot_detail_section.dart';
import '../widgets/plot_measurement_info.dart';
import 'new_plot_screen.dart';

/// একটি প্লটের সম্পূর্ণ তথ্য। এডিট করলে নতুন তথ্য এখানেই দেখানো হয়।
class PlotDetailsScreen extends ConsumerStatefulWidget {
  const PlotDetailsScreen({super.key, required this.plot});

  final Plot plot;

  @override
  ConsumerState<PlotDetailsScreen> createState() => _PlotDetailsScreenState();
}

class _PlotDetailsScreenState extends ConsumerState<PlotDetailsScreen> {
  late Plot plot = widget.plot;

  Future<void> _editPlot() async {
    final updated = await Navigator.push<Plot>(
      context,
      MaterialPageRoute(builder: (_) => NewPlotScreen(editingPlot: plot)),
    );
    if (!mounted || updated == null) return;

    setState(() => plot = updated);
    AppSnackBar.show(context, context.l10n.plotUpdated);
  }

  /// মোছার আগে একবার জিজ্ঞেস করে; বাতিল করলে `false`।
  Future<bool> _confirmDelete() async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.plotDeleteConfirmTitle),
        content: Text(l10n.plotDeleteConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.plotDeleteNo),
          ),
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: AppColors.errorTextColor,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.plotDeleteYes),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  /// নিশ্চিত করলে প্লট মুছে আগের পাতায় ফেরে। ভুল হলে কয়েক সেকেন্ডের মধ্যে
  /// "ফিরিয়ে আনুন" চেপে আবার সেভ করা যায়।
  Future<void> _deletePlot() async {
    if (!await _confirmDelete() || !mounted) return;
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final notifier = ref.read(plotsProvider.notifier);
    final deleted = plot;

    try {
      await notifier.delete(deleted.id);
    } on Exception {
      if (!mounted) return;
      AppSnackBar.show(context, l10n.plotDeleteFailed);
      return;
    }

    final history = ref.read(historyProvider.notifier);
    final unlinked = await _unlinkHistory(deleted, history);
    navigator.pop();
    AppSnackBar.showOn(
      messenger,
      l10n.plotDeleted,
      actionLabel: l10n.plotUndo,
      onAction: () => unawaited(_restore(notifier, history, deleted, unlinked)),
    );
  }

  /// একই দাগের আর কোনো প্লট না থাকলে ওই দাগে যুক্ত হিসাবগুলোকে "যুক্ত নয়" করে।
  /// ব্যর্থ হলেও প্লট মোছা বাতিল হয় না।
  Future<List<String>> _unlinkHistory(
    Plot deleted,
    HistoryNotifier history,
  ) async {
    try {
      final plots = ref.read(plotsProvider).value ?? const <Plot>[];
      final stillUsed = plots.any((p) => p.dagNumber == deleted.dagNumber);
      if (stillUsed) return const [];
      return await history.unlinkDag(deleted.dagNumber);
    } on Exception catch (error, stack) {
      debugPrint('History unlink failed: $error\n$stack');
      return const [];
    }
  }

  /// "ফিরিয়ে আনুন": প্লট ও তার আগের যুক্ত হিসাবগুলো ফেরত আনে।
  ///
  /// পাতা তখন বন্ধ, তাই `ref` নয়; আগে ধরে রাখা notifier ব্যবহার হয়।
  Future<void> _restore(
    PlotsNotifier notifier,
    HistoryNotifier history,
    Plot deleted,
    List<String> unlinked,
  ) async {
    await notifier.save(deleted);
    if (unlinked.isEmpty) return;
    await history.linkMany(unlinked, deleted.dagNumber);
  }

  bool _sharing = false;

  Future<void> _share() async {
    if (_sharing) return;
    setState(() => _sharing = true);
    try {
      await sharePlot(context, ref, plot);
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: SafeArea(
        child: Column(
          children: [
            Stack(
              children: [
                AppBarWidget(
                  leadingIcon: Icons.arrow_back_ios_new_outlined,
                  onLeadingPressed: () => Navigator.pop(context),
                  title: context.l10n.plotDetailsTitle,
                ),
                // AppBarWidget-এ action নেই, তাই এডিট বাটন উপরে বসানো।
                Positioned(
                  right: 52,
                  top: 0,
                  bottom: 0,
                  child: IconButton(
                    onPressed: _sharing ? null : () => unawaited(_share()),
                    tooltip: context.l10n.shareButton,
                    constraints: const BoxConstraints(
                      minWidth: 48,
                      minHeight: 48,
                    ),
                    icon: Icon(
                      Icons.share_outlined,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                ),
                Positioned(
                  right: 4,
                  top: 0,
                  bottom: 0,
                  child: IconButton(
                    onPressed: _editPlot,
                    tooltip: context.l10n.commonEdit,
                    constraints: const BoxConstraints(
                      minWidth: 48,
                      minHeight: 48,
                    ),
                    icon: Icon(
                      Icons.edit_outlined,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PlotDetailHeader(plot: plot),
                    const SizedBox(height: 12),
                    PlotDetailSection(
                      title: context.l10n.plotSectionAdmin,
                      icon: Icons.location_on_outlined,
                      child: PlotAdministrativeInfo(plot: plot),
                    ),
                    const SizedBox(height: 12),
                    PlotDetailSection(
                      title: context.l10n.plotSectionIdentity,
                      icon: Icons.landscape_outlined,
                      child: PlotIdentityInfo(plot: plot),
                    ),
                    if (!plot.boundaries.isEmpty) ...[
                      const SizedBox(height: 12),
                      PlotDetailSection(
                        title: context.l10n.plotSectionBoundaries,
                        icon: Icons.explore_outlined,
                        child: PlotBoundaryInfo(plot: plot),
                      ),
                    ],
                    const SizedBox(height: 12),
                    PlotDetailSection(
                      title: context.l10n.plotSectionMeasurement,
                      icon: Icons.straighten_outlined,
                      child: PlotMeasurementInfo(plot: plot),
                    ),
                    const SizedBox(height: 12),
                    PlotDetailSection(
                      title: context.l10n.resultTitle,
                      icon: Icons.calculate_outlined,
                      child: PlotCalculationResult(plot: plot),
                    ),
                    const SizedBox(height: 20),
                    OutlinedButton.icon(
                      onPressed: () => unawaited(_deletePlot()),
                      icon: const Icon(Icons.delete_outline),
                      label: Text(context.l10n.plotDelete),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                        foregroundColor: AppColors.errorTextColor,
                        side: const BorderSide(color: AppColors.errorTextColor),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
