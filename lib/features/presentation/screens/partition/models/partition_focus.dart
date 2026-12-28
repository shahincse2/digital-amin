import '../../converter/models/land_unit.dart';

/// ইউজার যে এককে লিখেছে (ফোকাস একক): প্রতিটি ভাগের নিজের একক, আর মোট জমির একক।
/// "বাকি" জমি মোট জমির এককে দেখানো হয়।
class PartitionFocus {
  const PartitionFocus({this.shares = const [], this.total = LandUnit.shotok});

  final List<LandUnit> shares;
  final LandUnit total;

  /// [index]-তম ভাগের একক; না থাকলে মোট জমির একক।
  LandUnit shareAt(int index) => index < shares.length ? shares[index] : total;
}
