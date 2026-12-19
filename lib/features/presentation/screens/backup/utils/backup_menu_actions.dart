import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/shared/utils/app_snack_bar.dart';
import 'package:flutter/material.dart' show ScaffoldMessenger;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/backup_providers.dart';
import 'restore_message.dart';

/// "ব্যাকআপ" বাটন: ব্যাকআপ ফাইল বানিয়ে শেয়ার-তালিকা খোলে।
Future<void> createBackup(BuildContext context, WidgetRef ref) async {
  final l10n = context.l10n;
  final messenger = ScaffoldMessenger.of(context);
  final outcome = await ref.read(backupActionsProvider).create();
  final message = switch (outcome) {
    BackupCreated(:final plots, :final history) => l10n.backupCreated(
      '$plots'.localized,
      '$history'.localized,
    ),
    BackupNothing() => l10n.backupEmpty,
    BackupFailed() => l10n.backupFailed,
  };
  AppSnackBar.showOn(messenger, message);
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
