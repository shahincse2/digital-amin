import '../constants/land_measurement_constants.dart';
import '../models/calculation_result.dart';
import '../models/measurement_input.dart';
import '../models/measurement_method.dart';

class LandCalculationService {
  const LandCalculationService();

  CalculationResult calculate({
    required MeasurementMethod method,
    required List<MeasurementInput> lengthInputs,
    required List<MeasurementInput> widthInputs,
  }) {
    final squareFeet = _calculateSquareFeet(
      method: method,
      lengthInputs: lengthInputs,
      widthInputs: widthInputs,
    );

    return CalculationResult(
      squareFeet: squareFeet,
      bigha: squareFeet /
          LandMeasurementConstants.squareFeetPerBigha,
      katha: squareFeet /
          LandMeasurementConstants.squareFeetPerKatha,
      shotok: squareFeet /
          LandMeasurementConstants.squareFeetPerShotok,
    );
  }

  // =========================
  // Calculate Square Feet
  // =========================

  double _calculateSquareFeet({
    required MeasurementMethod method,
    required List<MeasurementInput> lengthInputs,
    required List<MeasurementInput> widthInputs,
  }) {
    // -------------------------
    // দৈর্ঘ্যের Average
    // -------------------------

    final lengthAverage = _calculateAverage(
      inputs: lengthInputs,
      fieldName: 'দৈর্ঘ্য',
    );

    // -------------------------
    // প্রস্থের Average
    // -------------------------

    final widthAverage = _calculateAverage(
      inputs: widthInputs,
      fieldName: 'প্রস্থ',
    );

    // -------------------------
    // Feet এ Convert
    // -------------------------

    final lengthInFeet = _convertToFeet(
      lengthAverage,
      method,
    );

    final widthInFeet = _convertToFeet(
      widthAverage,
      method,
    );

    // -------------------------
    // Area
    // -------------------------

    return lengthInFeet * widthInFeet;
  }

  // =========================
  // Average
  // =========================

  double _calculateAverage({
    required List<MeasurementInput> inputs,
    required String fieldName,
  }) {
    if (inputs.isEmpty) {
      throw FormatException(
        '$fieldName এর মাপ দিন।',
      );
    }

    double total = 0;

    for (int i = 0; i < inputs.length; i++) {
      total += _parseInput(
        inputs[i],
        fieldName,
        i,
      );
    }

    return total / inputs.length;
  }

  // =========================
  // Convert to Feet
  // =========================

  double _convertToFeet(
      double value,
      MeasurementMethod method,
      ) {
    switch (method) {
      case MeasurementMethod.feet:
        return value;

      case MeasurementMethod.guniya:
        return value *
            LandMeasurementConstants.feetPerGuniya;

      case MeasurementMethod.nol:
        return value *
            LandMeasurementConstants.feetPerNol;
    }
  }

  // =========================
  // Parse Input
  // =========================

  double _parseInput(
      MeasurementInput input,
      String fieldName,
      int index,
      ) {
    final value = input.value.trim();

    if (value.isEmpty) {
      throw FormatException(
        '$fieldName ${index + 1} নম্বর ঘরটি খালি।',
      );
    }

    final number = double.tryParse(value);

    if (number == null) {
      throw FormatException(
        '$fieldName ${index + 1} নম্বর ঘরে সঠিক সংখ্যা দিন।',
      );
    }

    if (number <= 0) {
      throw FormatException(
        '$fieldName ${index + 1} নম্বর ঘরে ০-এর বেশি সংখ্যা দিন।',
      );
    }

    return number;
  }
}