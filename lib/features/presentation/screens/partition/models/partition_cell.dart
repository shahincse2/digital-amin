import '../../converter/models/land_unit.dart';

/// ছবির একটি ঘর: একজনের ভাগ অথবা "বাকি জমি"।
class PartitionCell {
  const PartitionCell({
    required this.title,
    required this.squareFeet,
    this.cutFeet,
    this.startFeet,
    this.endFeet,
    this.isRemaining = false,
    this.focusUnit = LandUnit.shotok,
    this.cutBFeet,
    this.startBFeet,
    this.endBFeet,
  });

  final String title;
  final double squareFeet;

  /// ঠিক-রাখা পাশ জানা থাকলে অন্য পাশের মাপ (ফুট)।
  final double? cutFeet;

  /// প্লটের এক মাথা থেকে এই ঘরের শুরু ও শেষ (পিলারের জায়গা)।
  final double? startFeet;
  final double? endFeet;

  /// ট্রাপিজিয়াম/ত্রিভুজে ২য় বাহুতে (ত্রিভুজে ভূমিতে) এই ঘরের মাপ ও পিলারের জায়গা।
  final double? cutBFeet;
  final double? startBFeet;
  final double? endBFeet;

  final bool isRemaining;

  /// ইউজারের বাছা একক; ঘরে এটাই আগে দেখায়।
  final LandUnit focusUnit;
}
