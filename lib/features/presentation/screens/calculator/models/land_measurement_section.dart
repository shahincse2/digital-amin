import 'land_shape_measurement.dart';

class LandMeasurementSection {
  const LandMeasurementSection({required this.parts});

  /// একই জমির বিভিন্ন অংশ।
  ///
  /// উদাহরণ:
  /// Part 1 → আয়তক্ষেত্র
  /// Part 2 → ত্রিভুজ
  /// Part 3 → ট্রাপিজিয়াম
  final List<LandShapeMeasurement> parts;

  /// মোট অংশের সংখ্যা।
  int get partCount => parts.length;

  /// কোনো অংশ নেই।
  bool get isEmpty => parts.isEmpty;

  /// অন্তত একটি অংশ আছে।
  bool get isNotEmpty => parts.isNotEmpty;

  /// নির্দিষ্ট index-এর অংশ।
  LandShapeMeasurement? partAt(int index) {
    if (index < 0 || index >= parts.length) {
      return null;
    }

    return parts[index];
  }

  /// নতুন অংশ যোগ করে নতুন object তৈরি করে।
  LandMeasurementSection addPart(LandShapeMeasurement part) {
    return LandMeasurementSection(parts: [...parts, part]);
  }

  /// নির্দিষ্ট অংশ update করে।
  LandMeasurementSection updatePart({
    required int index,
    required LandShapeMeasurement part,
  }) {
    if (index < 0 || index >= parts.length) {
      return this;
    }

    final updatedParts = List<LandShapeMeasurement>.from(parts);

    updatedParts[index] = part;

    return LandMeasurementSection(parts: updatedParts);
  }

  /// নির্দিষ্ট অংশ remove করে।
  LandMeasurementSection removePart(int index) {
    if (index < 0 || index >= parts.length) {
      return this;
    }

    final updatedParts = List<LandShapeMeasurement>.from(parts);

    updatedParts.removeAt(index);

    return LandMeasurementSection(parts: updatedParts);
  }

  /// সব অংশ remove করে নতুন empty section।
  LandMeasurementSection clear() {
    return const LandMeasurementSection(parts: []);
  }

  /// Immutable copy।
  LandMeasurementSection copyWith({List<LandShapeMeasurement>? parts}) {
    return LandMeasurementSection(parts: parts ?? this.parts);
  }
}
