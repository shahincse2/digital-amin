import '../../../calculator/models/land_measurement_section.dart';
import '../../../calculator/models/measurement_input.dart';
import '../../../calculator/models/measurement_method.dart';

class MeasurementHistory {
  const MeasurementHistory({
    required this.id,
    required this.method,
    required this.createdAt,
    required this.shotok,
    required this.isFavorite,
    this.lengthInputs = const [],
    this.widthInputs = const [],
    this.measurementSection,
    this.dagNumber,
  });

  final String id;

  final MeasurementMethod method;

  final DateTime createdAt;

  final double shotok;

  final bool isFavorite;

  // Legacy compatibility
  final List<MeasurementInput> lengthInputs;

  final List<MeasurementInput> widthInputs;

  // New multi-part structure
  final LandMeasurementSection? measurementSection;

  final String? dagNumber;

  bool get isLinked => dagNumber != null;

  bool get hasMultipleParts =>
      measurementSection != null && measurementSection!.partCount > 1;

  MeasurementHistory copyWith({
    String? id,
    MeasurementMethod? method,
    DateTime? createdAt,
    double? shotok,
    bool? isFavorite,
    List<MeasurementInput>? lengthInputs,
    List<MeasurementInput>? widthInputs,
    LandMeasurementSection? measurementSection,
    String? dagNumber,
    bool clearDagNumber = false,
  }) {
    return MeasurementHistory(
      id: id ?? this.id,
      method: method ?? this.method,
      createdAt: createdAt ?? this.createdAt,
      shotok: shotok ?? this.shotok,
      isFavorite: isFavorite ?? this.isFavorite,
      lengthInputs: lengthInputs ?? this.lengthInputs,
      widthInputs: widthInputs ?? this.widthInputs,
      measurementSection: measurementSection ?? this.measurementSection,
      dagNumber: clearDagNumber ? null : (dagNumber ?? this.dagNumber),
    );
  }
}
