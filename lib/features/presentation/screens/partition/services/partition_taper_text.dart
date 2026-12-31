import 'package:digital_amin/l10n/app_localizations.dart';

import '../models/partition_cell.dart';
import '../models/partition_shape.dart';
import '../models/quad_start.dart';
import 'quad_geometry.dart';
import 'partition_text.dart';

/// ট্রাপিজিয়াম/ত্রিভুজে প্রতিটি ঘরের বাহুর মাপ ও পিলারের জায়গার লেখা।
abstract final class PartitionTaperText {
  /// চতুর্ভুজে ভাগের দুই বাহুর নাম, গোনার দিক ধরে: যে কোণ থেকে ০ ফুট ধরা হয় সেটা আগে।
  /// যেমন গ কোণ থেকে খ-র দিকে গুনলে "গ–খ বাহু"।
  ///
  /// ঘোরানো না হলে বাহু দুটো ক–খ ও ঘ–গ, ঘোরানো হলে খ–গ ও ক–ঘ।
  static (String, String) quadSideNames(
    AppLocalizations l10n,
    QuadStart start, {
    required bool flip,
  }) {
    var first = start.isRotated ? (1, 2) : (0, 1);
    var second = start.isRotated ? (0, 3) : (3, 2);
    if (start.reversedWith(flip: flip)) {
      first = (first.$2, first.$1);
      second = (second.$2, second.$1);
    }
    final letters = quadCorners(l10n);
    String name((int, int) p) =>
        l10n.partitionQuadSideName(letters[p.$1], letters[p.$2]);
    return (name(first), name(second));
  }

  static String firstName(
    AppLocalizations l10n,
    PartitionShape shape, [
    QuadStart start = QuadStart.ab,
    bool flip = false,
  ]) {
    if (shape != PartitionShape.quadrilateral) {
      return l10n.partitionTaperSideFirst;
    }
    return quadSideNames(l10n, start, flip: flip).$1;
  }

  static String secondName(
    AppLocalizations l10n,
    PartitionShape shape, [
    QuadStart start = QuadStart.ab,
    bool flip = false,
  ]) {
    switch (shape) {
      case PartitionShape.triangle:
        return l10n.partitionTaperBase;
      case PartitionShape.quadrilateral:
        return quadSideNames(l10n, start, flip: flip).$2;
      case PartitionShape.rectangle:
      case PartitionShape.trapezoid:
        return l10n.partitionTaperSideSecond;
    }
  }

  /// যেমন ["১ম বাহু ১৭ ফুট: পিলার ৩৪–৫১", "২য় বাহু ১৫ ফুট: পিলার ৩০–৪৫"]। ত্রিভুজে শুধু ভূমি।
  static List<String> lines(
    AppLocalizations l10n,
    PartitionCell cell,
    PartitionShape shape, [
    QuadStart start = QuadStart.ab,
    bool flip = false,
  ]) {
    String line(String name, double? cut, double? start, double? end) =>
        l10n.partitionTaperLine(
          name,
          PartitionText.number(cut ?? 0),
          PartitionText.number(start ?? 0),
          PartitionText.number(end ?? 0),
        );

    return [
      if (cell.cutFeet != null)
        line(
          firstName(l10n, shape, start, flip),
          cell.cutFeet,
          cell.startFeet,
          cell.endFeet,
        ),
      if (cell.cutBFeet != null)
        line(
          secondName(l10n, shape, start, flip),
          cell.cutBFeet,
          cell.startBFeet,
          cell.endBFeet,
        ),
      if (cell.endLineFeet != null)
        l10n.partitionTaperCutLine(PartitionText.number(cell.endLineFeet ?? 0)),
    ];
  }

  /// চতুর্ভুজের চার বাহুর লেখা: ক–খ, খ–গ, গ–ঘ, ঘ–ক (যেমন "ক–খ বাহু: ৬৮ ফুট")।
  ///
  /// [g] আসল আকার; লেখা সবসময় ক–খ, খ–গ, গ–ঘ, ঘ–ক ক্রমে।
  static List<String> quadSideLabels(AppLocalizations l10n, QuadGeometry g) => [
    sideLabel(l10n, l10n.partitionQuadSideFirst, g.ab),
    sideLabel(l10n, l10n.partitionQuadSideThird, g.bc),
    sideLabel(l10n, l10n.partitionQuadSideSecond, g.dc),
    sideLabel(l10n, l10n.partitionQuadSideFourth, g.da),
  ];

  /// ছবির কোণের অক্ষর: সবসময় ক (উপরে-বাঁয়ে), খ (উপরে-ডানে), গ (নিচে-ডানে), ঘ (নিচে-বাঁয়ে)।
  static List<String> quadCorners(AppLocalizations l10n) => [
    l10n.partitionCornerA,
    l10n.partitionCornerB,
    l10n.partitionCornerC,
    l10n.partitionCornerD,
  ];

  /// ছবির চার দিকের নাম, ওপর-ডান-নিচ-বাঁ ক্রমে: ক–খ পূর্ব, খ–গ দক্ষিণ, গ–ঘ পশ্চিম, ঘ–ক উত্তর।
  static List<String> quadCompass(AppLocalizations l10n) => [
    l10n.boundaryEast,
    l10n.boundarySouth,
    l10n.boundaryWest,
    l10n.boundaryNorth,
  ];

  /// ইউজারের দেওয়া কর্ণ ছবির কোন দুই কোণের মধ্যে (কোণের সূচক): ক–গ = ০–২, খ–ঘ = ১–৩।
  static (int, int) quadDiagonalPair({required bool isBd}) =>
      isBd ? (1, 3) : (0, 2);

  /// "পিলারের দূরত্ব … বাহু থেকে গোনা" লেখা।
  static String quadNote(
    AppLocalizations l10n,
    QuadStart start, {
    required bool flip,
  }) {
    final side = switch (start) {
      QuadStart.ab => l10n.partitionQuadSideFirst,
      QuadStart.bc => l10n.partitionQuadSideThird,
      QuadStart.cd => l10n.partitionQuadSideSecond,
      QuadStart.da => l10n.partitionQuadSideFourth,
    };
    return l10n.partitionQuadNote(
      quadCorners(l10n)[start.startCorner(flip: flip)],
      side,
    );
  }

  /// ছবির উপর/নিচের বাহুর শিরোনাম, যেমন "১ম বাহু: ৩৪ ফুট"।
  static String sideLabel(AppLocalizations l10n, String name, double feet) =>
      '$name: ${l10n.partitionFeet(PartitionText.number(feet))}';
}
