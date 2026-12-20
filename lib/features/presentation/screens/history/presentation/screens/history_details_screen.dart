import 'dart:async';

import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/app/app_scaffold.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/settings/settings_provider.dart';
import 'package:digital_amin/core/share/share_service.dart';
import 'package:digital_amin/shared/utils/app_snack_bar.dart';
import 'package:digital_amin/shared/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../calculator/utils/result_share_text.dart';
import '../../../calculator/utils/share_input_lines.dart';
import '../../../calculator/widgets/result_summary_card.dart';
import '../../domain/entities/measurement_history.dart';
import '../models/history_breakdown.dart';
import '../providers/history_providers.dart';
import '../utils/history_text.dart';
import '../widgets/history_part_card.dart';

/// একটি সেভ করা হিসাবের বিস্তারিত: অংশ, দেওয়া মাপ, মোট ফল; শেয়ার ও মোছা।
class HistoryDetailsScreen extends ConsumerWidget {
  const HistoryDetailsScreen({super.key, required this.item});

  final MeasurementHistory item;

  HistoryBreakdown _breakdown(WidgetRef ref) =>
      HistoryBreakdown.of(item, ref.read(landUnitSystemProvider));

  List<List<String>> _inputLines(HistoryBreakdown breakdown, int index) =>
      ShareInputLines.forPart(breakdown.parts[index], item.method);

  Future<void> _share(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final breakdown = _breakdown(ref);
    final text = ResultShareText.build(
      l10n,
      method: item.method,
      parts: [
        for (var i = 0; i < breakdown.parts.length; i++)
          SharePart(
            breakdown.parts[i].shape,
            breakdown.areas[i],
            triangleAreas: breakdown.triangleAreas[i],
            inputs: _inputLines(breakdown, i),
          ),
      ],
      result: breakdown.result,
    );

    try {
      await ref.read(shareServiceProvider).shareText(text);
    } on Exception {
      if (!context.mounted) return;
      AppSnackBar.show(context, l10n.shareFailed);
    }
  }

  Future<bool> _confirmDelete(BuildContext context) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.historyDeleteConfirmTitle),
        content: Text(l10n.historyDeleteConfirmBody),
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

  /// নিশ্চিত করলে মুছে আগের পাতায় ফেরে; ভুল হলে "ফিরিয়ে আনুন" দিয়ে ফেরানো যায়।
  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    if (!await _confirmDelete(context) || !context.mounted) return;
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final notifier = ref.read(historyProvider.notifier);

    try {
      await notifier.delete(item.id);
    } on Exception {
      if (!context.mounted) return;
      AppSnackBar.show(context, l10n.historyDeleteFailed);
      return;
    }

    navigator.pop();
    AppSnackBar.showOn(
      messenger,
      l10n.historyDeleted,
      actionLabel: l10n.plotUndo,
      onAction: () => unawaited(notifier.add(item)),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final breakdown = _breakdown(ref);

    return AppScaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppBarWidget(
              leadingIcon: Icons.arrow_back_ios_new_outlined,
              onLeadingPressed: () => Navigator.pop(context),
              title: l10n.historyDetailsTitle,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      HistoryText.date(l10n, item.createdAt),
                      style: const TextStyle(
                        fontSize: 15,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Semantics(
                      header: true,
                      child: Text(
                        HistoryText.title(l10n, item),
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    for (var i = 0; i < breakdown.parts.length; i++) ...[
                      HistoryPartCard(
                        number: i + 1,
                        shape: breakdown.parts[i].shape,
                        squareFeet: breakdown.areas[i],
                        triangleAreas: breakdown.triangleAreas[i],
                        inputLines: _inputLines(breakdown, i),
                      ),
                      const SizedBox(height: 10),
                    ],
                    const SizedBox(height: 6),
                    ResultSummaryCard(result: breakdown.result),
                    const SizedBox(height: 20),
                    OutlinedButton.icon(
                      onPressed: () => unawaited(_share(context, ref)),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                      ),
                      icon: const Icon(Icons.share_outlined),
                      label: Text(l10n.shareButton),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () => unawaited(_delete(context, ref)),
                      icon: const Icon(Icons.delete_outline),
                      label: Text(l10n.historyDelete),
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
