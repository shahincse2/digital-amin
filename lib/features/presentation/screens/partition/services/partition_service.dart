import '../models/partition_result.dart';
import '../models/partition_shape.dart';
import '../models/quad_start.dart';
import 'quad_geometry.dart';

/// জমির বাটোয়ারার খাঁটি হিসাব (UI ছাড়া, তাই টেস্ট করা সহজ)।
///
/// সব মান বর্গফুটে। এককের রূপান্তর কলারের কাজ।
class PartitionService {
  const PartitionService();

  /// [totalSquareFeet] মোট জমি; [shareSquareFeet] প্রত্যেকের ভাগ (ক্রমানুসারে)।
  /// [widthFeet] দিলে প্রতিটি ভাগের লম্বা ও পিলারের জায়গা (প্রস্থ ঠিক রেখে) বের হয়।
  PartitionResult split({
    required double totalSquareFeet,
    required List<double> shareSquareFeet,
    double? widthFeet,
  }) {
    _check(totalSquareFeet, allowZero: false);
    for (final share in shareSquareFeet) {
      _check(share, allowZero: true);
    }
    final width = widthFeet;
    if (width != null) _check(width, allowZero: false);

    var cursor = 0.0;
    var used = 0.0;
    final shares = <PartitionShare>[];
    for (final area in shareSquareFeet) {
      used += area;
      if (width == null) {
        shares.add(PartitionShare(squareFeet: area));
        continue;
      }
      final length = area / width;
      shares.add(
        PartitionShare(
          squareFeet: area,
          lengthFeet: length,
          startFeet: cursor,
          endFeet: cursor + length,
        ),
      );
      cursor += length;
    }

    return PartitionResult(
      totalSquareFeet: totalSquareFeet,
      shares: shares,
      remainingSquareFeet: totalSquareFeet - used,
      widthFeet: width,
    );
  }

  /// ট্রাপিজিয়াম বা ত্রিভুজের ভাগ: প্রতিটি ভাগ মোট জমির যত অংশ, দুই বাহুকেই তত অংশে কাটা হয়।
  ///
  /// [sideBFeet] ২য় বাহু (ত্রিভুজে ভূমি); [sideAFeet] ১ম বাহু, ত্রিভুজে `null`।
  /// বাহুর মাপ থেকে ক্ষেত্রফল ধরা হয় না; ভাগের অনুপাত মোট জমির সঙ্গেই মাপা হয়।
  PartitionResult splitTapered({
    required double totalSquareFeet,
    required List<double> shareSquareFeet,
    required double sideBFeet,
    double? sideAFeet,
  }) {
    _check(totalSquareFeet, allowZero: false);
    for (final share in shareSquareFeet) {
      _check(share, allowZero: true);
    }
    _check(sideBFeet, allowZero: false);
    if (sideAFeet != null) _check(sideAFeet, allowZero: false);

    return _tapered(
      totalSquareFeet: totalSquareFeet,
      shareSquareFeet: shareSquareFeet,
      sideBFeet: sideBFeet,
      sideAFeet: sideAFeet,
      tFor: (fraction) => fraction,
    );
  }

  /// চতুর্ভুজের ভাগ: ক–খ ও ঘ–গ বাহুতে একই অনুপাতের বিন্দু জোড়া হয়।
  ///
  /// [ab] ক–খ, [bc] খ–গ, [cd] গ–ঘ, [da] ঘ–ক, [diagonal] ক–গ। ভাগের ক্ষেত্রফল ঠিক রাখতে
  /// অনুপাত বর্গীয় সমীকরণ থেকে বের হয়। মাপে আকার না মিললে বা উত্তল না হলে [ArgumentError]।
  PartitionResult splitQuadrilateral({
    required double totalSquareFeet,
    required List<double> shareSquareFeet,
    required double ab,
    required double bc,
    required double cd,
    required double da,
    required double diagonal,
    QuadStart start = QuadStart.ab,
    bool flip = false,
    bool diagonalIsBd = false,
  }) {
    _check(totalSquareFeet, allowZero: false);
    for (final share in shareSquareFeet) {
      _check(share, allowZero: true);
    }
    // দেওয়া কর্ণ খ–ঘ হলে আগে ক–গ কর্ণ বের করে নেওয়া হয়।
    final base = QuadGeometry.of(
      ab: ab,
      bc: bc,
      cd: cd,
      da: da,
      diagonal: diagonalIsBd
          ? QuadGeometry.acFromBd(ab: ab, bc: bc, cd: cd, da: da, bd: diagonal)
          : diagonal,
    );
    // ক–খ বা গ–ঘ থেকে শুরু: কোণ ঘুরিয়ে (খ, গ, ঘ, ক) নিলে সেই বাহুই ঘ–ক-র জায়গায় আসে;
    // তখন কর্ণ হয় খ–ঘ, যা আকার থেকেই বের হয়।
    final geometry = start.isRotated
        ? QuadGeometry.of(
            ab: bc,
            bc: cd,
            cd: da,
            da: ab,
            diagonal: base.otherDiagonal,
          )
        : base;
    return _tapered(
      totalSquareFeet: totalSquareFeet,
      shareSquareFeet: shareSquareFeet,
      sideBFeet: geometry.dc,
      sideAFeet: geometry.ab,
      // উল্টো মাথা থেকে শুরু হলে দূরত্ব সেখান থেকে মাপা হয়: u = ১ − (শুরুর উল্টো দিক থেকে বাকি অংশের অনুপাত)।
      tFor: start.reversedWith(flip: flip)
          ? (f) => 1 - geometry.tAtFraction(f >= 1 ? 0.0 : 1 - f)
          : geometry.tAtFraction,
      geometry: geometry,
      shown: base,
      start: start,
      flip: flip,
      diagonalIsBd: diagonalIsBd,
    );
  }

  /// [tFor] মোট জমির অংশ (০–১) থেকে বাহুর অনুপাত বের করে; ট্রাপিজিয়ামে দুটো সমান।
  PartitionResult _tapered({
    required double totalSquareFeet,
    required List<double> shareSquareFeet,
    required double sideBFeet,
    required double? sideAFeet,
    required double Function(double fraction) tFor,
    QuadGeometry? geometry,
    QuadGeometry? shown,
    QuadStart start = QuadStart.ab,
    bool flip = false,
    bool diagonalIsBd = false,
  }) {
    var cursor = 0.0;
    final shares = <PartitionShare>[];
    for (final area in shareSquareFeet) {
      final from = tFor(cursor / totalSquareFeet);
      cursor += area;
      final to = tFor(cursor / totalSquareFeet);
      shares.add(
        PartitionShare(
          squareFeet: area,
          startFraction: from,
          endFraction: to,
          lengthFeet: sideAFeet == null ? null : (to - from) * sideAFeet,
          startFeet: sideAFeet == null ? null : from * sideAFeet,
          endFeet: sideAFeet == null ? null : to * sideAFeet,
          lengthBFeet: (to - from) * sideBFeet,
          startBFeet: from * sideBFeet,
          endBFeet: to * sideBFeet,
          endLineFeet: geometry?.cutLength(
            start.reversedWith(flip: flip) ? 1 - to : to,
          ),
        ),
      );
    }

    final shape = geometry != null
        ? PartitionShape.quadrilateral
        : sideAFeet == null
        ? PartitionShape.triangle
        : PartitionShape.trapezoid;
    return PartitionResult(
      totalSquareFeet: totalSquareFeet,
      shares: shares,
      remainingSquareFeet: totalSquareFeet - cursor,
      widthFeet: null,
      shape: shape,
      sideAFeet: sideAFeet,
      sideBFeet: sideBFeet,
      quad: shown,
      quadStart: start,
      quadFlip: flip,
      quadDiagonalIsBd: diagonalIsBd,
    );
  }

  void _check(double value, {required bool allowZero}) {
    final bad = value.isNaN || value.isInfinite || value < 0;
    if (bad || (!allowZero && value == 0)) {
      throw ArgumentError('invalid partition value: $value');
    }
  }
}
