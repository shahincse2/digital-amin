import 'package:digital_amin/l10n/app_localizations.dart';

import '../models/partition_cell.dart';
import '../models/partition_shape.dart';
import 'partition_text.dart';

/// ট্রাপিজিয়াম/ত্রিভুজে প্রতিটি ঘরের বাহুর মাপ ও পিলারের জায়গার লেখা।
abstract final class PartitionTaperText {
  static String firstName(AppLocalizations l10n) =>
      l10n.partitionTaperSideFirst;

  static String secondName(AppLocalizations l10n, PartitionShape shape) =>
      shape == PartitionShape.triangle
      ? l10n.partitionTaperBase
      : l10n.partitionTaperSideSecond;

  /// যেমন ["১ম বাহু ১৭ ফুট: পিলার ৩৪–৫১", "২য় বাহু ১৫ ফুট: পিলার ৩০–৪৫"]। ত্রিভুজে শুধু ভূমি।
  static List<String> lines(
    AppLocalizations l10n,
    PartitionCell cell,
    PartitionShape shape,
  ) {
    String line(String name, double? cut, double? start, double? end) =>
        l10n.partitionTaperLine(
          name,
          PartitionText.number(cut ?? 0),
          PartitionText.number(start ?? 0),
          PartitionText.number(end ?? 0),
        );

    return [
      if (cell.cutFeet != null)
        line(firstName(l10n), cell.cutFeet, cell.startFeet, cell.endFeet),
      if (cell.cutBFeet != null)
        line(
          secondName(l10n, shape),
          cell.cutBFeet,
          cell.startBFeet,
          cell.endBFeet,
        ),
    ];
  }

  /// ছবির উপর/নিচের বাহুর শিরোনাম, যেমন "১ম বাহু: ৩৪ ফুট"।
  static String sideLabel(AppLocalizations l10n, String name, double feet) =>
      '$name: ${l10n.partitionFeet(PartitionText.number(feet))}';
}
