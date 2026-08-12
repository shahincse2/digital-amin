import '../../../calculator/models/measurement_input.dart';
import '../../../calculator/models/measurement_method.dart';

class MeasurementHistory {
  const MeasurementHistory({
    required this.id,
    required this.method,
    required this.createdAt,
    required this.shotok,
    required this.isFavorite,
    required this.lengthInputs,
    required this.widthInputs,
    this.dagNumber,
  });

  final String id;

  final MeasurementMethod method;

  final DateTime createdAt;

  final double shotok;

  final bool isFavorite;

  final List<MeasurementInput> lengthInputs;

  final List<MeasurementInput> widthInputs;

  final String? dagNumber;

  bool get isLinked => dagNumber != null;

  MeasurementHistory copyWith({
    String? id,
    MeasurementMethod? method,
    DateTime? createdAt,
    double? shotok,
    bool? isFavorite,
    List<MeasurementInput>? lengthInputs,
    List<MeasurementInput>? widthInputs,
    String? dagNumber,
  }) {
    return MeasurementHistory(
      id: id ?? this.id,
      method: method ?? this.method,
      createdAt: createdAt ?? this.createdAt,
      shotok: shotok ?? this.shotok,
      isFavorite: isFavorite ?? this.isFavorite,
      lengthInputs: lengthInputs ?? this.lengthInputs,
      widthInputs: widthInputs ?? this.widthInputs,
      dagNumber: dagNumber ?? this.dagNumber,
    );
  }
}