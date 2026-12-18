import 'dart:async';

import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/app/app_scaffold.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/l10n/app_localizations.dart';
import 'package:digital_amin/shared/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../history/presentation/providers/history_providers.dart';
import '../../plot/presentation/providers/plot_providers.dart';
import '../data/backup_codec.dart';
import '../providers/backup_providers.dart';
import '../widgets/backup_action_card.dart';

/// প্লট ও হিসাবের ইতিহাসের ব্যাকআপ ফাইল বানানো এবং সেখান থেকে ফিরিয়ে আনার পাতা।
class BackupScreen extends ConsumerStatefulWidget {
  const BackupScreen({super.key});

  @override
  ConsumerState<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends ConsumerState<BackupScreen> {
  bool _busy = false;
  String? _message;
  bool _isError = false;

  Future<void> _run(Future<(String, bool)> Function(AppLocalizations) job) async {
    if (_busy) return;
    final l10n = context.l10n;
    setState(() {
      _busy = true;
      _message = null;
    });
    final (message, isError) = await job(l10n);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _message = message;
      _isError = isError;
    });
  }

  Future<(String, bool)> _create(AppLocalizations l10n) async {
    final outcome = await ref.read(backupActionsProvider).create();
    return switch (outcome) {
      BackupCreated(:final plots, :final history) => (
        l10n.backupCreated('$plots'.localized, '$history'.localized),
        false,
      ),
      BackupNothing() => (l10n.backupEmpty, true),
      BackupFailed() => (l10n.backupFailed, true),
    };
  }

  Future<(String, bool)> _restore(AppLocalizations l10n) async {
    final outcome = await ref.read(backupActionsProvider).restore();
    return switch (outcome) {
      RestoreDone(:final plots, :final history, :final skipped) =>
        plots + history == 0
            ? (l10n.restoreNothing, true)
            : (
                [
                  l10n.restoreDone('$plots'.localized, '$history'.localized),
                  if (skipped > 0) l10n.restoreSkipped('$skipped'.localized),
                ].join(' '),
                false,
              ),
      RestoreCancelled() => ('', false),
      RestoreInvalid(:final problem) => (
        switch (problem) {
          BackupProblem.notBackup => l10n.restoreNotBackup,
          BackupProblem.tooNew => l10n.restoreTooNew,
          BackupProblem.corrupt => l10n.restoreCorrupt,
        },
        true,
      ),
      RestoreFailed() => (l10n.restoreFailed, true),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final plots = ref.watch(plotsProvider).value?.length ?? 0;
    final history = ref.watch(historyProvider).value?.length ?? 0;
    final message = _message;

    return AppScaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppBarWidget(
              title: l10n.backupTitle,
              leadingIcon: Icons.arrow_back_ios_new_outlined,
              onLeadingPressed: () => Navigator.pop(context),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text(
                    l10n.backupIntro,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: AppColors.blackColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.backupCounts('$plots'.localized, '$history'.localized),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  BackupActionCard(
                    icon: Icons.upload_file_outlined,
                    title: l10n.backupCreateTitle,
                    hint: l10n.backupCreateHint,
                    buttonText: l10n.backupCreateButton,
                    onPressed: _busy ? null : () => unawaited(_run(_create)),
                  ),
                  const SizedBox(height: 12),
                  BackupActionCard(
                    icon: Icons.download_outlined,
                    title: l10n.backupRestoreTitle,
                    hint: l10n.backupRestoreHint,
                    buttonText: l10n.backupRestoreButton,
                    onPressed: _busy ? null : () => unawaited(_run(_restore)),
                  ),
                  if (_busy) ...[
                    const SizedBox(height: 16),
                    Semantics(
                      liveRegion: true,
                      child: Row(
                        children: [
                          const SizedBox.square(
                            dimension: 22,
                            child: CircularProgressIndicator(strokeWidth: 3),
                          ),
                          const SizedBox(width: 12),
                          Expanded(child: Text(l10n.backupBusy)),
                        ],
                      ),
                    ),
                  ],
                  if (message != null && message.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    _ResultMessage(message: message, isError: _isError),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ফলাফলের বার্তা। রঙের সাথে আইকনও থাকে, শুধু রঙে অর্থ বোঝানো হয় না।
class _ResultMessage extends StatelessWidget {
  const _ResultMessage({required this.message, required this.isError});

  final String message;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final color = isError ? AppColors.errorTextColor : AppColors.successColor;

    return Semantics(
      liveRegion: true,
      container: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isError
              ? AppColors.dangerBackground
              : AppColors.successBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExcludeSemantics(
              child: Icon(
                isError ? Icons.error_outline : Icons.check_circle_outline,
                color: color,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: TextStyle(fontSize: 16, height: 1.4, color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
