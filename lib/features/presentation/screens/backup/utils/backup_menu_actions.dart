import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/l10n/app_localizations.dart';
import 'package:digital_amin/shared/utils/app_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/backup_providers.dart';
import 'restore_message.dart';

enum _BackupTarget { device, share }

/// "ব্যাকআপ" বাটন: কোথায় রাখবেন জিজ্ঞেস করে (ফোনের স্টোরেজ বা শেয়ার), তারপর ব্যাকআপ করে।
Future<void> createBackup(BuildContext context, WidgetRef ref) async {
  final l10n = context.l10n;
  final messenger = ScaffoldMessenger.of(context);
  final target = await showModalBottomSheet<_BackupTarget>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(
              l10n.backupChooseTitle,
              style: Theme.of(sheetContext).textTheme.titleMedium,
            ),
          ),
          ListTile(
            leading: const Icon(Icons.save_alt_outlined),
            title: Text(l10n.backupToDevice),
            onTap: () => Navigator.pop(sheetContext, _BackupTarget.device),
          ),
          ListTile(
            leading: const Icon(Icons.share_outlined),
            title: Text(l10n.backupToShare),
            onTap: () => Navigator.pop(sheetContext, _BackupTarget.share),
          ),
        ],
      ),
    ),
  );
  if (target == null) return;

  final actions = ref.read(backupActionsProvider);
  final outcome = switch (target) {
    _BackupTarget.device => await actions.saveToDevice(),
    _BackupTarget.share => await actions.create(),
  };
  final message = switch (outcome) {
    final BackupCreated created => _createdMessage(l10n, created),
    BackupNothing() => l10n.backupEmpty,
    BackupFailed() => l10n.backupFailed,
  };
  AppSnackBar.showOn(messenger, message);
}

/// ব্যাকআপ বানানোর পর বার্তা: প্লট ও হিসাবের সংখ্যা, সঙ্গে মূল্য ও আমিন প্রোফাইল থাকলে তাও।
String _createdMessage(AppLocalizations l10n, BackupCreated created) {
  final plots = '${created.plots}'.localized;
  final history = '${created.history}'.localized;
  final savedTo = created.savedTo;
  return [
    if (savedTo == null)
      l10n.backupCreated(plots, history)
    else
      l10n.backupSavedToDevice(savedTo, plots, history),
    if (created.prices > 0)
      l10n.backupExtraPrices('${created.prices}'.localized),
    if (created.partitions > 0)
      l10n.backupExtraPartitions('${created.partitions}'.localized),
    if (created.hasProfile) l10n.backupExtraProfile,
  ].join(' ');
}

/// "রিস্টোর" বাটন: ফাইল বাছিয়ে তথ্য ফিরিয়ে আনে।
Future<void> restoreBackup(BuildContext context, WidgetRef ref) async {
  final l10n = context.l10n;
  final messenger = ScaffoldMessenger.of(context);
  final outcome = await ref.read(backupActionsProvider).restore();
  final (message, _) = describeRestore(l10n, outcome);
  if (message.isEmpty) return;
  AppSnackBar.showOn(messenger, message);
}
