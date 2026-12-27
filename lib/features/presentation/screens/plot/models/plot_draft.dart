import '../../calculator/models/calculation_result.dart';
import '../../calculator/models/land_measurement_section.dart';
import '../../calculator/models/measurement_input.dart';
import '../../calculator/models/measurement_method.dart';
import '../domain/entities/plot.dart';
import 'plot_boundaries.dart';

class PlotDraft {
  const PlotDraft({
    this.division,
    this.district,
    this.upazila,
    this.union,
    this.mouza,
    this.jlNumber,
    this.dagNumber,
    this.khatianNumber,
    this.ownerName,
    this.boundaries = const PlotBoundaries(),
    this.measurementMethod,
    this.lengthInputs = const [],
    this.widthInputs = const [],
    this.calculationResult,
    this.measurementSection,
    this.historyId,
  });

  final String? division;
  final String? district;
  final String? upazila;
  final String? union;
  final String? mouza;
  final String? jlNumber;

  final String? dagNumber;
  final String? khatianNumber;
  final String? ownerName;
  final PlotBoundaries boundaries;

  final MeasurementMethod? measurementMethod;

  // Legacy compatibility
  final List<MeasurementInput> lengthInputs;
  final List<MeasurementInput> widthInputs;

  final CalculationResult? calculationResult;

  // New multi-part structure
  final LandMeasurementSection? measurementSection;

  final String? historyId;

  bool get hasCalculation => calculationResult != null;

  PlotDraft copyWith({
    String? division,
    String? district,
    String? upazila,
    String? union,
    String? mouza,
    String? jlNumber,
    String? dagNumber,
    String? khatianNumber,
    String? ownerName,
    PlotBoundaries? boundaries,
    MeasurementMethod? measurementMethod,
    List<MeasurementInput>? lengthInputs,
    List<MeasurementInput>? widthInputs,
    CalculationResult? calculationResult,
    LandMeasurementSection? measurementSection,
    String? historyId,
  }) {
    return PlotDraft(
      division: division ?? this.division,
      district: district ?? this.district,
      upazila: upazila ?? this.upazila,
      union: union ?? this.union,
      mouza: mouza ?? this.mouza,
      jlNumber: jlNumber ?? this.jlNumber,
      dagNumber: dagNumber ?? this.dagNumber,
      khatianNumber: khatianNumber ?? this.khatianNumber,
      ownerName: ownerName ?? this.ownerName,
      boundaries: boundaries ?? this.boundaries,
      measurementMethod: measurementMethod ?? this.measurementMethod,
      lengthInputs: lengthInputs ?? this.lengthInputs,
      widthInputs: widthInputs ?? this.widthInputs,
      calculationResult: calculationResult ?? this.calculationResult,
      measurementSection: measurementSection ?? this.measurementSection,
      historyId: historyId ?? this.historyId,
    );
  }

  factory PlotDraft.fromPlot(Plot plot) {
    return PlotDraft(
      division: plot.division,
      district: plot.district,
      upazila: plot.upazila,
      union: plot.union,
      mouza: plot.mouza,
      jlNumber: plot.jlNumber,
      dagNumber: plot.dagNumber,
      khatianNumber: plot.khatianNumber,
      ownerName: plot.ownerName,
      boundaries: plot.boundaries,
      measurementMethod: plot.measurementMethod,
      lengthInputs: plot.lengthInputs ?? const [],
      widthInputs: plot.widthInputs ?? const [],
      calculationResult: plot.calculationResult,
      measurementSection: plot.measurementSection,
    );
  }
}
