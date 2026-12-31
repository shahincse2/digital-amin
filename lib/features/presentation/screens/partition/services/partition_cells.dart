import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/l10n/app_localizations.dart';

import '../models/partition_cell.dart';
import '../models/partition_focus.dart';
import '../models/partition_result.dart';
import '../models/partition_shape.dart';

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
          cutBFeet: result.shares[i].lengthBFeet,
          startBFeet: result.shares[i].startBFeet,
          endBFeet: result.shares[i].endBFeet,
          endLineFeet: result.shares[i].endLineFeet,
          focusUnit: focus.shareAt(i),
        ),
    ];
    final rest = result.remainingSquareFeet;
    if (!result.isBalanced && !result.isOver) {
      if (result.shape != PartitionShape.rectangle) {
        cells.add(_taperedRest(l10n, result, rest, focus));
        return cells;
      }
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

  /// চতুর্ভুজের ছবিতে ঘরের সীমার অনুপাত (০–১): ক–খ বাহুর [ab] ফুটের কত অংশ।
  ///
  /// [reversed] হলে দূরত্ব উল্টো মাথা থেকে মাপা, তাই ছবির অনুপাত উল্টে (১ − দূরত্ব/[ab]) নিতে হয়।
  static List<double> quadBoundaries(
    List<PartitionCell> cells,
    double ab, {
    bool reversed = false,
  }) {
    if (cells.isEmpty || ab <= 0) return const [0, 1];
    final raw = [
      (cells.first.startFeet ?? 0) / ab,
      for (final c in cells) (c.endFeet ?? ab) / ab,
    ];
    return reversed ? [for (final u in raw) 1 - u] : raw;
  }

  /// ট্রাপিজিয়াম/ত্রিভুজে "বাকি" ঘর: শেষ ভাগের পর থেকে বাহুর শেষ পর্যন্ত।
  static PartitionCell _taperedRest(
    AppLocalizations l10n,
    PartitionResult result,
    double rest,
    PartitionFocus focus,
  ) {
    final from = result.shares.isEmpty
        ? 0.0
        : result.shares.last.endFraction ?? 0.0;
    final a = result.sideAFeet;
    final b = result.sideBFeet ?? 0.0;
    return PartitionCell(
      title: l10n.partitionRemainingTitle,
      squareFeet: rest,
      cutFeet: a == null ? null : (1 - from) * a,
      startFeet: a == null ? null : from * a,
      endFeet: a,
      cutBFeet: (1 - from) * b,
      startBFeet: from * b,
      endBFeet: b,
      isRemaining: true,
      focusUnit: focus.total,
    );
  }
}
