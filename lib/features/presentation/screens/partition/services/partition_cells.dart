import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/l10n/app_localizations.dart';

import '../models/partition_cell.dart';
import '../models/partition_focus.dart';
import '../models/partition_result.dart';

/// বাটোয়ারার ফল থেকে ছবি ও রিপোর্টের ঘরগুলো বানায়।
abstract final class PartitionCells {
  /// প্রতিটি ভাগ একটি ঘর; কিছু জমি বাকি থাকলে শেষে "বাকি" ঘর।
  static List<PartitionCell> build(
    AppLocalizations l10n,
    PartitionResult result, [
    PartitionFocus focus = const PartitionFocus(),
  ]) {
    final fixed = result.widthFeet;
    final cells = <PartitionCell>[
      for (var i = 0; i < result.shares.length; i++)
        PartitionCell(
          title: l10n.partitionShareTitle('${i + 1}'.localized),
          squareFeet: result.shares[i].squareFeet,
          cutFeet: result.shares[i].lengthFeet,
          startFeet: result.shares[i].startFeet,
          endFeet: result.shares[i].endFeet,
          focusUnit: focus.shareAt(i),
        ),
    ];
    final rest = result.remainingSquareFeet;
    if (!result.isBalanced && !result.isOver) {
      final cut = fixed == null ? null : rest / fixed;
      final start = cells.isEmpty ? null : cells.last.endFeet;
      cells.add(
        PartitionCell(
          title: l10n.partitionRemainingTitle,
          squareFeet: rest,
          cutFeet: cut,
          startFeet: start,
          endFeet: start == null || cut == null ? null : start + cut,
          isRemaining: true,
          focusUnit: focus.total,
        ),
      );
    }
    return cells;
  }
}
