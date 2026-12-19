import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/l10n/app_localizations.dart';

import '../data/backup_codec.dart';
import '../providers/backup_providers.dart';

/// ফিরিয়ে আনার ফল থেকে দেখানোর বার্তা ও সেটা ভুলের কি না।
/// ফাইল না বাছলে বার্তা ফাঁকা।
(String message, bool isError) describeRestore(
  AppLocalizations l10n,
  RestoreOutcome outcome,
) {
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
