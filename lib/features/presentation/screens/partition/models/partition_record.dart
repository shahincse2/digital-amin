import '../../converter/models/land_unit.dart';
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
}
