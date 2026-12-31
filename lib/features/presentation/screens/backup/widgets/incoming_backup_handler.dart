import 'dart:async';

import 'package:digital_amin/app/router/app_router.dart';
import 'package:digital_amin/core/files/incoming_file_channel.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/l10n/app_localizations.dart';
import 'package:digital_amin/shared/utils/app_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/backup_codec.dart';
import '../providers/backup_providers.dart';
import '../utils/restore_message.dart';

/// অ্যাপের ওপরে বসে থাকে। বাইরে থেকে ব্যাকআপ ফাইল দিয়ে অ্যাপ খুললে জিজ্ঞেস করে
/// ফিরিয়ে আনবে কি না (ফাইল খুঁজে বাছার ঝামেলা ছাড়াই)।
class IncomingBackupHandler extends ConsumerStatefulWidget {
  const IncomingBackupHandler({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<IncomingBackupHandler> createState() =>
      _IncomingBackupHandlerState();
}

class _IncomingBackupHandlerState extends ConsumerState<IncomingBackupHandler> {
  bool _dialogOpen = false;

  @override
  void initState() {
    super.initState();
    IncomingFileChannel.listen((text) => unawaited(_handle(text)));
    unawaited(_takeInitial());
  }

  @override
  void dispose() {
    IncomingFileChannel.stopListening();
    super.dispose();
  }

  Future<void> _takeInitial() async {
    final text = await IncomingFileChannel.takeInitial();
    if (text != null) await _handle(text);
  }

  /// স্প্ল্যাশ শেষ হওয়া পর্যন্ত (সর্বোচ্চ ১৫ সেকেন্ড) অপেক্ষা করে মূল পাতায় আসার জন্য।
  Future<BuildContext?> _readyContext() async {
    for (var i = 0; i < 30; i++) {
      final context = navigatorKey.currentContext;
      final path = appRouter.routeInformationProvider.value.uri.path;
      if (context != null && context.mounted && path != '/splash') {
        return context;
      }
      await Future<void>.delayed(const Duration(milliseconds: 500));
    }
    return null;
  }

  Future<void> _handle(String text) async {
    if (_dialogOpen) return;
    _dialogOpen = true;
    try {
      final context = await _readyContext();
      if (context == null || !context.mounted) return;
      final l10n = AppLocalizations.of(context);
      final messenger = ScaffoldMessenger.of(context);
      final actions = ref.read(backupActionsProvider);

      final BackupData data;
      try {
        data = BackupCodec.decode(text);
      } on BackupException catch (error) {
        final (message, _) = describeRestore(
          l10n,
          RestoreInvalid(error.problem),
        );
        AppSnackBar.showOn(messenger, message);
        return;
      }

      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => _ConfirmDialog(
          l10n: l10n,
          plots: data.plots.length,
          history: data.history.length,
          prices: data.prices.length,
          partitions: data.partitions.length,
        ),
      );
      if (confirmed != true) return;

      final outcome = await actions.restoreFromText(text);
      final (message, _) = describeRestore(l10n, outcome);
      AppSnackBar.showOn(messenger, message);
    } finally {
      _dialogOpen = false;
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

class _ConfirmDialog extends StatelessWidget {
  const _ConfirmDialog({
    required this.l10n,
    required this.plots,
    required this.history,
    required this.prices,
    required this.partitions,
  });

  final AppLocalizations l10n;
  final int plots;
  final int history;
  final int prices;
  final int partitions;

  @override
  Widget build(BuildContext context) {
    final buttonStyle = TextButton.styleFrom(
      minimumSize: const Size(64, 48),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    );

    return AlertDialog(
      title: Text(l10n.incomingBackupTitle),
      content: Text(
        [
          l10n.incomingBackupBody('$plots'.localized, '$history'.localized),
          if (prices > 0) l10n.backupExtraPrices('$prices'.localized),
          if (partitions > 0)
            l10n.backupExtraPartitions('$partitions'.localized),
        ].join(' '),
        style: const TextStyle(fontSize: 16, height: 1.5),
      ),
      actions: [
        TextButton(
          style: buttonStyle,
          onPressed: () => Navigator.pop(context, false),
          child: Text(l10n.incomingBackupNo),
        ),
        TextButton(
          style: buttonStyle,
          onPressed: () => Navigator.pop(context, true),
          child: Text(l10n.incomingBackupYes),
        ),
      ],
    );
  }
}
