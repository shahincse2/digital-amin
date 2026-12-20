import 'package:digital_amin/core/clock/clock_provider.dart';
import 'package:digital_amin/core/files/backup_file_picker.dart';
import 'package:digital_amin/core/files/backup_file_saver.dart';
import 'package:digital_amin/core/share/share_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../history/presentation/providers/history_providers.dart';
import '../../plot/presentation/providers/plot_providers.dart';
import '../data/backup_codec.dart';

/// ব্যাকআপ বানানোর ফল।
sealed class BackupOutcome {
  const BackupOutcome();
}

final class BackupCreated extends BackupOutcome {
  const BackupCreated({
    required this.plots,
    required this.history,
    this.savedTo,
  });

  final int plots;
  final int history;

  /// ফোনে সেভ করলে ফাইলের জায়গা; শেয়ার করলে `null`।
  final String? savedTo;
}

/// ব্যাকআপ করার মতো কিছু নেই।
final class BackupNothing extends BackupOutcome {
  const BackupNothing();
}

final class BackupFailed extends BackupOutcome {
  const BackupFailed();
}

/// ফিরিয়ে আনার ফল।
sealed class RestoreOutcome {
  const RestoreOutcome();
}

final class RestoreDone extends RestoreOutcome {
  const RestoreDone({
    required this.plots,
    required this.history,
    required this.skipped,
  });

  final int plots;
  final int history;
  final int skipped;
}

/// ব্যবহারকারী কোনো ফাইল বাছেননি।
final class RestoreCancelled extends RestoreOutcome {
  const RestoreCancelled();
}

final class RestoreInvalid extends RestoreOutcome {
  const RestoreInvalid(this.problem);

  final BackupProblem problem;
}

final class RestoreFailed extends RestoreOutcome {
  const RestoreFailed();
}

/// ব্যাকআপ বানানো ও ফিরিয়ে আনার কাজ।
///
/// ফিরিয়ে আনা যোগ করার ধরনে হয়: আগের কিছু মোছে না; একই id থাকলে ফাইলের রেকর্ড
/// বসে। ফাইল পুরো পড়ে ঠিক আছে দেখার পরেই সেভ শুরু হয়।
class BackupActions {
  BackupActions(this._ref);

  final Ref _ref;

  Future<BackupOutcome> create() async {
    try {
      final plots = await _ref.read(plotsProvider.future);
      final history = await _ref.read(historyProvider.future);
      if (plots.isEmpty && history.isEmpty) return const BackupNothing();

      final now = _ref.read(clockProvider)();
      final content = BackupCodec.encode(
        plots: plots,
        history: history,
        now: now,
      );
      await _ref
          .read(shareServiceProvider)
          .shareFile(
            fileName: fileName(now),
            content: content,
            text: 'Digital Amin backup',
          );
      return BackupCreated(plots: plots.length, history: history.length);
    } on Exception catch (error, stack) {
      debugPrint('[Backup] create failed: $error\n$stack');
      return const BackupFailed();
    }
  }

  /// ব্যাকআপ ফাইল ফোনের ডাউনলোড ফোল্ডারে সেভ করে।
  Future<BackupOutcome> saveToDevice() async {
    try {
      final plots = await _ref.read(plotsProvider.future);
      final history = await _ref.read(historyProvider.future);
      if (plots.isEmpty && history.isEmpty) return const BackupNothing();

      final now = _ref.read(clockProvider)();
      final path = await _ref
          .read(backupFileSaverProvider)
          .saveText(
            fileName: fileName(now),
            content: BackupCodec.encode(
              plots: plots,
              history: history,
              now: now,
            ),
          );
      return BackupCreated(
        plots: plots.length,
        history: history.length,
        savedTo: path,
      );
    } on Exception catch (error, stack) {
      debugPrint('[Backup] save to device failed: $error\n$stack');
      return const BackupFailed();
    }
  }

  /// ব্যাকআপের লেখা (ফাইল ছাড়া কপি-পেস্টের জন্য); কিছু না থাকলে বা না পারলে `null`।
  Future<({String text, int plots, int history})?> backupText() async {
    try {
      final plots = await _ref.read(plotsProvider.future);
      final history = await _ref.read(historyProvider.future);
      if (plots.isEmpty && history.isEmpty) return null;

      final text = BackupCodec.encode(
        plots: plots,
        history: history,
        now: _ref.read(clockProvider)(),
      );
      return (text: text, plots: plots.length, history: history.length);
    } on Exception catch (error, stack) {
      debugPrint('[Backup] text failed: $error\n$stack');
      return null;
    }
  }

  /// ফাইল বেছে নিয়ে ফিরিয়ে আনে।
  Future<RestoreOutcome> restore() async {
    final String? text;
    try {
      text = await _ref.read(backupFilePickerProvider).pickText();
    } on FormatException {
      return const RestoreInvalid(BackupProblem.notBackup);
    } on Exception catch (error, stack) {
      // যেমন ফাইল-বাছাইয়ের প্লাগিন চালু না থাকলে (অ্যাপ নতুন করে বিল্ড না করলে)।
      debugPrint('[Backup] picking the file failed: $error\n$stack');
      return const RestoreFailed();
    }
    if (text == null) return const RestoreCancelled();
    return restoreFromText(text);
  }

  /// [text] (ব্যাকআপের লেখা) পড়ে ফিরিয়ে আনে।
  Future<RestoreOutcome> restoreFromText(String text) async {
    final BackupData data;
    try {
      data = BackupCodec.decode(text);
    } on BackupException catch (error) {
      return RestoreInvalid(error.problem);
    }

    try {
      final plots = _ref.read(plotsProvider.notifier);
      for (final plot in data.plots) {
        await plots.save(plot);
      }
      final history = _ref.read(historyProvider.notifier);
      for (final item in data.history) {
        await history.add(item);
      }
      return RestoreDone(
        plots: data.plots.length,
        history: data.history.length,
        skipped: data.skipped,
      );
    } on Exception catch (error, stack) {
      debugPrint('[Backup] restore failed: $error\n$stack');
      return const RestoreFailed();
    }
  }

  /// যেমন `digital_amin_backup_2026-12-18.json`।
  static String fileName(DateTime now) {
    String two(int value) => value.toString().padLeft(2, '0');
    return 'digital_amin_backup_${now.year}-${two(now.month)}-${two(now.day)}.json';
  }
}

final backupActionsProvider = Provider<BackupActions>(BackupActions.new);
