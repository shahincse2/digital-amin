import 'dart:async';

import 'package:digital_amin/app/app_scaffold.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/shared/utils/app_snack_bar.dart';
import 'package:digital_amin/shared/widgets/app_bar_widget.dart';
import 'package:digital_amin/shared/widgets/empty_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/land_price_record.dart';
import '../providers/land_price_history_provider.dart';
import '../widgets/land_price_record_card.dart';

/// সেভ করা মূল্যের হিসাবের তালিকা। মুছলে "ফিরিয়ে আনুন" দেখায়।
class LandPriceHistoryScreen extends ConsumerWidget {
  const LandPriceHistoryScreen({super.key});

  /// মোছে, তারপর "ফিরিয়ে আনুন" সহ বার্তা দেখায়।
  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    LandPriceRecord record,
  ) async {
    final notifier = ref.read(landPriceHistoryProvider.notifier);
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;

    await notifier.delete(record.id);
    AppSnackBar.showOn(
      messenger,
      l10n.landPriceDeleted,
      actionLabel: l10n.landPriceUndo,
      onAction: () => unawaited(notifier.add(record)),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final records = ref.watch(landPriceHistoryProvider);
    final l10n = context.l10n;

    return AppScaffold(
      body: Column(
        children: [
          AppBarWidget(
            leadingIcon: Icons.arrow_back_ios_new_outlined,
            onLeadingPressed: Navigator.of(context).pop,
            title: l10n.landPriceSavedList,
          ),
          Expanded(
            child: records.isEmpty
                ? EmptyState(
                    icon: Icons.payments_outlined,
                    title: l10n.landPriceHistoryEmpty,
                    hint: l10n.landPriceHistoryEmptyHint,
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                    itemCount: records.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (_, index) => LandPriceRecordCard(
                      record: records[index],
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
