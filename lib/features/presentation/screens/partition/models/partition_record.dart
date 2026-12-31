import '../../converter/models/land_unit.dart';
import 'partition_shape.dart';
import 'quad_start.dart';
import 'partition_side.dart';

/// একজনের ভাগের ইনপুট: যা লেখা হয়েছে ও তার একক।
class PartitionShareInput {
  const PartitionShareInput(this.value, this.unit);

  final double value;
  final LandUnit unit;
}

/// সেভ করা একটি বাটোয়ারা। ইনপুটই সেভ হয়; ফল খোলার সময় আবার হিসাব হয়।
class PartitionRecord {
  const PartitionRecord({
    required this.id,
    required this.createdAt,
    required this.totalValue,
    required this.totalUnit,
    required this.side,
    required this.shares,
    this.fixedFeet,
    this.shape = PartitionShape.rectangle,
    this.sideAFeet,
    this.sideBFeet,
    this.sideCFeet,
    this.sideDFeet,
    this.diagonalFeet,
    this.quadStart = QuadStart.ab,
    this.quadFlip = false,
    this.diagonalIsBd = false,
  });

  final String id;
  final DateTime createdAt;

  /// মোট জমি, [totalUnit] এককে।
  final double totalValue;
  final LandUnit totalUnit;

  /// কোন পাশ ঠিক রাখা হয়েছে এবং তার মাপ (ফুট); মাপ না দিলে `null`।
  final PartitionSide side;
  final double? fixedFeet;

  final List<PartitionShareInput> shares;

  /// জমির আকার; আয়তক্ষেত্র না হলে [sideAFeet] (ট্রাপিজিয়ামের ১ম বাহু) ও [sideBFeet]
  /// (২য় বাহু বা ত্রিভুজের ভূমি) ব্যবহার হয়।
  final PartitionShape shape;
  final double? sideAFeet;
  final double? sideBFeet;

  /// চতুর্ভুজের খ–গ বাহু, ঘ–ক বাহু ও ক–গ কর্ণ (ফুট)। [sideAFeet] = ক–খ, [sideBFeet] = ঘ–গ।
  final double? sideCFeet;
  final double? sideDFeet;
  final double? diagonalFeet;

  /// চতুর্ভুজে ভাগ কোন বাহু থেকে শুরু।
  final QuadStart quadStart;

  /// `true` হলে অংশ ১ ওই বাহুর দ্বিতীয় মাথার কোণ থেকে শুরু।
  final bool quadFlip;

  /// [diagonalFeet] খ–ঘ কর্ণের মাপ হলে `true`; নইলে ক–গ।
  final bool diagonalIsBd;
}
