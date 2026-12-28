import 'dart:async';

import 'package:digital_amin/app/app_scaffold.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/settings/settings_provider.dart';
import 'package:digital_amin/shared/utils/app_snack_bar.dart';
import 'package:digital_amin/shared/widgets/app_bar_widget.dart';
import 'package:digital_amin/shared/widgets/empty_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../converter/services/land_converter_service.dart';
import '../models/partition_record.dart';
import '../providers/partition_history_provider.dart';
import '../widgets/partition_record_card.dart';

/// সেভ করা বাটোয়ারার তালিকা। ছুঁলে সেটি ফিরিয়ে দেয় (বাটোয়ারার পাতায় খোলে);
/// মুছলে "ফিরিয়ে আনুন" দেখায়।
class PartitionHistoryScreen extends ConsumerWidget {
  const PartitionHistoryScreen({super.key});

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    PartitionRecord record,
  ) async {
    final notifier = ref.read(partitionHistoryProvider.notifier);
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;

    await notifier.delete(record.id);
    AppSnackBar.showOn(
      messenger,
      l10n.partitionDeleted,
      actionLabel: l10n.plotUndo,
      onAction: () => unawaited(notifier.add(record)),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final records = ref.watch(partitionHistoryProvider);
    final converter = LandConverterService(
      units: ref.watch(landUnitSystemProvider),
    );
    final l10n = context.l10n;

    return AppScaffold(
      body: Column(
        children: [
          AppBarWidget(
            leadingIcon: Icons.arrow_back_ios_new_outlined,
            onLeadingPressed: Navigator.of(context).pop,
            title: l10n.partitionSavedList,
          ),
          Expanded(
            child: records.isEmpty
                ? EmptyState(
                    icon: Icons.call_split,
                    title: l10n.partitionHistoryEmpty,
                    hint: l10n.partitionHistoryEmptyHint,
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                    itemCount: records.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (_, index) => PartitionRecordCard(
                      record: records[index],
                      converter: converter,
                      onOpen: () => Navigator.of(context).pop(records[index]),
                      onDelete: () =>
                          unawaited(_delete(context, ref, records[index])),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
