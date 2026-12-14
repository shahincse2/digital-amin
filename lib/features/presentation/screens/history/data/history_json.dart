import 'package:digital_amin/core/storage/json_fields.dart';
import 'package:digital_amin/features/presentation/screens/calculator/data/measurement_json.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/history/domain/entities/measurement_history.dart';

Map<String, dynamic> historyToJson(MeasurementHistory history) => {
      'id': history.id,
      'method': history.method.name,
      'createdAt': history.createdAt.toUtc().toIso8601String(),
      'shotok': history.shotok,
      'isFavorite': history.isFavorite,
      'dagNumber': history.dagNumber,
      ...legacyInputsToJson(
        section: history.measurementSection,
        length: history.lengthInputs,
        width: history.widthInputs,
      ),
    };

MeasurementHistory historyFromJson(Map<String, dynamic> json) {
  final section = optionalSectionFromJson(json);
  final legacy = legacyInputsOf(json, section);
  return MeasurementHistory(
    id: json.reqString('id'),
    method: MeasurementMethod.values.byName(json.reqString('method')),
    createdAt: json.reqDate('createdAt'),
    shotok: json.reqDouble('shotok'),
    isFavorite: json.boolOr('isFavorite', fallback: false),
    dagNumber: json.optString('dagNumber'),
    lengthInputs: legacy.length,
    widthInputs: legacy.width,
    measurementSection: section,
  );
}
