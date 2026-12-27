import 'package:digital_amin/core/storage/json_fields.dart';
import 'package:digital_amin/features/presentation/screens/calculator/data/measurement_json.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/calculation_result.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/plot/domain/entities/plot.dart';
import 'package:digital_amin/features/presentation/screens/plot/models/plot_boundaries.dart';

Map<String, dynamic> plotToJson(Plot plot) => {
  'id': plot.id,
  'division': plot.division,
  'district': plot.district,
  'upazila': plot.upazila,
  'union': plot.union,
  'mouza': plot.mouza,
  'jlNumber': plot.jlNumber,
  'dagNumber': plot.dagNumber,
  'khatianNumber': plot.khatianNumber,
  'ownerName': plot.ownerName,
  if (!plot.boundaries.isEmpty) 'boundaries': plot.boundaries.toJson(),
  'shotok': plot.shotok,
  'method': plot.measurementMethod.name,
  'createdAt': plot.createdAt.toUtc().toIso8601String(),
  'result': _resultToJson(plot.calculationResult),
  ...legacyInputsToJson(
    section: plot.measurementSection,
    length: plot.lengthInputs ?? const [],
    width: plot.widthInputs ?? const [],
  ),
};

Plot plotFromJson(Map<String, dynamic> json) {
  final section = optionalSectionFromJson(json);
  final legacy = legacyInputsOf(json, section);
  return Plot(
    id: json.reqString('id'),
    division: json.reqString('division'),
    district: json.reqString('district'),
    upazila: json.reqString('upazila'),
    union: json.reqString('union'),
    mouza: json.reqString('mouza'),
    jlNumber: json.reqString('jlNumber'),
    dagNumber: json.reqString('dagNumber'),
    khatianNumber: json.optString('khatianNumber'),
    ownerName: json.optString('ownerName'),
    boundaries: PlotBoundaries.fromJson(json.optMap('boundaries')),
    shotok: json.reqDouble('shotok'),
    measurementMethod: MeasurementMethod.values.byName(
      json.reqString('method'),
    ),
    createdAt: json.reqDate('createdAt'),
    calculationResult: _resultFromJson(json.optMap('result')),
    lengthInputs: legacy.length,
    widthInputs: legacy.width,
    measurementSection: section,
  );
}

Map<String, dynamic>? _resultToJson(CalculationResult? result) {
  if (result == null) return null;
  return {
    'squareFeet': result.squareFeet,
    'bigha': result.bigha,
    'katha': result.katha,
    'shotok': result.shotok,
  };
}

CalculationResult? _resultFromJson(Map<String, dynamic>? json) {
  if (json == null) return null;
  return CalculationResult(
    squareFeet: json.reqDouble('squareFeet'),
    bigha: json.reqDouble('bigha'),
    katha: json.reqDouble('katha'),
    shotok: json.reqDouble('shotok'),
  );
}
