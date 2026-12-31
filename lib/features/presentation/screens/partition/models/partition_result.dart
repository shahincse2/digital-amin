import '../services/quad_geometry.dart';
import 'partition_shape.dart';
import 'quad_start.dart';

/// একজনের ভাগ।
class PartitionShare {
  const PartitionShare({
    required this.squareFeet,
    this.lengthFeet,
    this.startFeet,
    this.endFeet,
    this.lengthBFeet,
    this.startBFeet,
    this.endBFeet,
    this.startFraction,
    this.endFraction,
    this.endLineFeet,
  });

  final double squareFeet;

  /// প্লটের প্রস্থ জানা থাকলে এই ভাগের লম্বা (ফুট); নইলে `null`।
  final double? lengthFeet;

  /// প্লটের এক মাথা থেকে এই ভাগ কত ফুটে শুরু ও শেষ (সীমানা পিলারের জায়গা)।
  final double? startFeet;
  final double? endFeet;

  /// ট্রাপিজিয়াম/ত্রিভুজে ২য় বাহুতে (ত্রিভুজে ভূমিতে) এই ভাগের মাপ ও পিলারের জায়গা।
  /// ১ম বাহুর মাপ উপরের [lengthFeet], [startFeet], [endFeet]-এ থাকে (ত্রিভুজে `null`)।
  final double? lengthBFeet;
  final double? startBFeet;
  final double? endBFeet;

  /// বাহুর কত অংশ থেকে কত অংশ (০–১) এই ভাগ; আয়তক্ষেত্রে `null`।
  final double? startFraction;
  final double? endFraction;

  /// চতুর্ভুজে এই ভাগের শেষের কাটা রেখার দৈর্ঘ্য (ফুট); অন্য আকারে `null`।
  final double? endLineFeet;
}

/// বাটোয়ারার ফল। সব মান বর্গফুটে (কোথাও গোল করা হয় না)।
class PartitionResult {
  const PartitionResult({
    required this.totalSquareFeet,
    required this.shares,
    required this.remainingSquareFeet,
    required this.widthFeet,
    this.shape = PartitionShape.rectangle,
    this.sideAFeet,
    this.sideBFeet,
    this.quad,
    this.quadStart = QuadStart.ab,
    this.quadFlip = false,
    this.quadDiagonalIsBd = false,
  });

  final double totalSquareFeet;
  final List<PartitionShare> shares;

  /// মোট জমি থেকে সব ভাগ বাদ দিলে যা থাকে; ঋণাত্মক মানে ভাগ বেশি হয়ে গেছে।
  final double remainingSquareFeet;

  final double? widthFeet;

  final PartitionShape shape;

  /// ট্রাপিজিয়ামের ১ম বাহু (ত্রিভুজে `null`) ও ২য় বাহু/ভূমি (ফুট)।
  final double? sideAFeet;
  final double? sideBFeet;

  /// চতুর্ভুজের আসল আকার (ছবি আঁকার জন্য, কোণ ক খ গ ঘ ক্রমে); অন্য আকারে `null`।
  /// ক–খ বা গ–ঘ থেকে শুরু হলে হিসাব ঘোরানো আকারে হয়, কিন্তু এখানে আসলটাই থাকে।
  final QuadGeometry? quad;

  /// চতুর্ভুজের ভাগ কোন বাহু থেকে শুরু (দূরত্বও ওই বাহু থেকে মাপা)।
  ///
  final QuadStart quadStart;

  /// `true` হলে অংশ ১ ওই বাহুর দ্বিতীয় মাথার কোণ থেকে শুরু।
  final bool quadFlip;

  /// ইউজার কর্ণ হিসেবে খ–ঘ দিয়েছে (`true`) না ক–গ (`false`); ছবিতে ড্যাশ রেখা সেটাই।
  final bool quadDiagonalIsBd;

  double get usedSquareFeet =>
      shares.fold(0, (sum, share) => sum + share.squareFeet);

  /// ভাগ ও মোট জমি মিলেছে কি না (খুব ছোট ভাসমান বিন্দুর ভুল উপেক্ষা করে)।
  bool get isBalanced => remainingSquareFeet.abs() < 1e-6;

  bool get isOver => remainingSquareFeet < -1e-6;
}
