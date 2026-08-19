import 'land_shape_measurement.dart';

class LandMeasurementSection {
  const LandMeasurementSection({
    this.parts = const [],
  });

  final List<LandShapeMeasurement> parts;

  int get partCount => parts.length;

  bool get isEmpty => parts.isEmpty;

  bool get isNotEmpty => parts.isNotEmpty;

  LandShapeMeasurement partAt(int index) {
    return parts[index];
  }

  LandMeasurementSection addPart(LandShapeMeasurement part,) {
    return LandMeasurementSection(
      parts: [
        ...parts,
        part,
      ],
    );
  }

  LandMeasurementSection updatePart(int index,
      LandShapeMeasurement part,) {
    final updated = List<LandShapeMeasurement>.from(parts);

    updated[index] = part;

    return LandMeasurementSection(
      parts: updated,
    );
  }

  LandMeasurementSection removePart(int index,) {
    final updated = List<LandShapeMeasurement>.from(parts);

    updated.removeAt(index);

    return LandMeasurementSection(
      parts: updated,
    );
  }

  LandMeasurementSection clear() {
    return const LandMeasurementSection();
  }

  LandMeasurementSection copyWith({
    List<LandShapeMeasurement>? parts,
  }) {
    return LandMeasurementSection(
      parts: parts ?? this.parts,
    );
  }
}