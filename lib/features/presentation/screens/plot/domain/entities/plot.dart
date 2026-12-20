import '../../../calculator/models/calculation_result.dart';
import '../../../calculator/models/land_measurement_section.dart';
import '../../../calculator/models/measurement_input.dart';
import '../../../calculator/models/measurement_method.dart';

class Plot {
  const Plot({
    required this.id,
    required this.division,
    required this.district,
    required this.upazila,
    required this.union,
    required this.mouza,
    required this.jlNumber,
    required this.dagNumber,
    required this.shotok,
    required this.measurementMethod,
    required this.createdAt,
    this.khatianNumber,
    this.ownerName,
    this.lengthInputs,
    this.widthInputs,
    this.calculationResult,
    this.measurementSection,
  });

  final String id;

  final String division;
  final String district;
  final String upazila;
  final String union;
  final String mouza;
  final String jlNumber;

  final String dagNumber;

  final String? khatianNumber;
  final String? ownerName;

  final double shotok;

  final MeasurementMethod measurementMethod;

  final DateTime createdAt;

  final List<MeasurementInput>? lengthInputs;

  final List<MeasurementInput>? widthInputs;

  final CalculationResult? calculationResult;

  final LandMeasurementSection? measurementSection;
}
