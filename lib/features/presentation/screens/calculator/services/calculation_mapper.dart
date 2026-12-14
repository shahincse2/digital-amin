import 'package:digital_amin/features/presentation/screens/calculator/models/calculation_result.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_measurement_section.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_input.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/history/domain/entities/measurement_history.dart';
import 'package:digital_amin/features/presentation/screens/plot/models/plot_draft.dart';

/// পুরোনো মডেলগুলো প্রথম অংশের দৈর্ঘ্য ও প্রস্থ আলাদা করে চায়।
/// TODO(step-5): মডেল বদলালে এই সেতু সরিয়ে দেওয়া হবে।
({List<MeasurementInput> length, List<MeasurementInput> width}) _legacyInputs(
  LandMeasurementSection section,
) {
  final groups = section.parts.first.groups;
  return (
    length: groups.isNotEmpty
        ? List<MeasurementInput>.from(groups[0].inputs)
        : <MeasurementInput>[],
    width: groups.length > 1
        ? List<MeasurementInput>.from(groups[1].inputs)
        : <MeasurementInput>[],
  );
}

/// হিসাব থেকে ইতিহাসের রেকর্ড বানায়।
MeasurementHistory buildHistory({
  required String id,
  required DateTime createdAt,
  required MeasurementMethod method,
  required CalculationResult result,
  required LandMeasurementSection section,
}) {
  final legacy = _legacyInputs(section);
  return MeasurementHistory(
    id: id,
    method: method,
    createdAt: createdAt,
    shotok: result.shotok,
    isFavorite: false,
    lengthInputs: legacy.length,
    widthInputs: legacy.width,
    measurementSection: section,
  );
}

/// হিসাব থেকে প্লটের খসড়া বানায়। [historyId] দিয়ে ইতিহাসের সঙ্গে জোড়া লাগে।
PlotDraft buildPlotDraft({
  required PlotDraft? initial,
  required String historyId,
  required MeasurementMethod method,
  required CalculationResult result,
  required LandMeasurementSection section,
}) {
  final legacy = _legacyInputs(section);
  return (initial ?? const PlotDraft()).copyWith(
    measurementMethod: method,
    lengthInputs: legacy.length,
    widthInputs: legacy.width,
    calculationResult: result,
    measurementSection: section,
    historyId: historyId,
  );
}
