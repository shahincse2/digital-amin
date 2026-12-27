import '../models/partition_result.dart';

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

  void _check(double value, {required bool allowZero}) {
    final bad = value.isNaN || value.isInfinite || value < 0;
    if (bad || (!allowZero && value == 0)) {
      throw ArgumentError('invalid partition value: $value');
    }
  }
}
