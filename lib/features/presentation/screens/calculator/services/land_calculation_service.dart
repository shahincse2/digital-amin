import '../constants/land_measurement_constants.dart';
import '../models/calculation_result.dart';
import '../models/measurement_input.dart';
import '../models/measurement_method.dart';

class LandCalculationService {
  const LandCalculationService();

  // =========================================
  // Calculate
  // =========================================

  CalculationResult calculate({
    required MeasurementMethod method,
    required List<MeasurementInput> lengthInputs,
    required List<MeasurementInput> widthInputs,
  }) {
    if (lengthInputs.isEmpty ||
        widthInputs.isEmpty) {
      throw ArgumentError(
        'দৈর্ঘ্য এবং প্রস্থের মাপ দিন।',
      );
    }

    final lengthInFeet =
    _calculateAverageInFeet(
      inputs: lengthInputs,
      method: method,
      fieldName: 'দৈর্ঘ্য',
    );

    final widthInFeet =
    _calculateAverageInFeet(
      inputs: widthInputs,
      method: method,
      fieldName: 'প্রস্থ',
    );

    final squareFeet =
        lengthInFeet * widthInFeet;

    return CalculationResult(
      squareFeet: squareFeet,
      bigha: squareFeet /
          LandMeasurementConstants
              .squareFeetPerBigha,
      katha: squareFeet /
          LandMeasurementConstants
              .squareFeetPerKatha,
      shotok: squareFeet /
          LandMeasurementConstants
              .squareFeetPerShotok,
    );
  }

  // =========================================
  // Average
  // =========================================

  double _calculateAverageInFeet({
    required List<MeasurementInput> inputs,
    required MeasurementMethod method,
    required String fieldName,
  }) {
    double totalFeet = 0;

    for (int i = 0; i < inputs.length; i++) {
      totalFeet += _convertInputToFeet(
        input: inputs[i],
        method: method,
        fieldName: fieldName,
        index: i,
      );
    }

    return totalFeet / inputs.length;
  }

  // =========================================
  // Convert To Feet
  // =========================================

  double _convertInputToFeet({
    required MeasurementInput input,
    required MeasurementMethod method,
    required String fieldName,
    required int index,
  }) {
    switch (method) {
    // =======================================
    // Feet
    // =======================================

      case MeasurementMethod.feet:
        final feet = _parse(
          input.primaryController.text,
          fieldName,
          index,
        );

        final inchText =
        input.secondaryController.text
            .trim();

        final inches =
        inchText.isEmpty
            ? 0
            : _parse(
          inchText,
          '$fieldName-এর ইঞ্চি',
          index,
        );

        if (inches >= 12) {
          throw FormatException(
            '$fieldName ${index + 1} নম্বর ঘরের ইঞ্চি ১২-এর কম হতে হবে।',
          );
        }

        return feet + (inches / 12);

    // =======================================
    // Guniya
    // =======================================

      case MeasurementMethod.guniya:
        final guniya = _parse(
          input.primaryController.text,
          fieldName,
          index,
        );

        return guniya *
            LandMeasurementConstants.feetPerGuniya;

    // =======================================
    // Nol
    // =======================================

      case MeasurementMethod.nol:
        final nol = _parse(
          input.primaryController.text,
          fieldName,
          index,
        );

        final hatText =
        input.secondaryController.text
            .trim();

        final inchText =
        input.inchController.text
            .trim();

        final hat =
        hatText.isEmpty
            ? 0
            : _parse(
          hatText,
          '$fieldName-এর হাত',
          index,
        );

        final inches =
        inchText.isEmpty
            ? 0
            : _parse(
          inchText,
          '$fieldName-এর ইঞ্চি',
          index,
        );

        if (hat >= 4) {
          throw FormatException(
            '$fieldName ${index + 1} নম্বর ঘরের হাত ৪-এর কম হতে হবে।',
          );
        }

        if (inches >= 18) {
          throw FormatException(
            '$fieldName ${index + 1} নম্বর ঘরের ইঞ্চি ১৮-এর কম হতে হবে।',
          );
        }

        final nolInFeet =
            nol *
                LandMeasurementConstants
                    .feetPerNol;

        final hatInFeet =
            hat *
                LandMeasurementConstants
                    .feetPerHat;

        final inchInFeet =
            inches / 12;

        return nolInFeet +
            hatInFeet +
            inchInFeet;
    }
  }

  // =========================================
  // Parse
  // =========================================

  double _parse(
      String value,
      String fieldName,
      int index,
      ) {
    final text = value.trim();

    if (text.isEmpty) {
      throw FormatException(
        '$fieldName ${index + 1} নম্বর ঘরটি খালি।',
      );
    }

    final number =
    double.tryParse(text);

    if (number == null) {
      throw FormatException(
        '$fieldName ${index + 1} নম্বর ঘরে সঠিক সংখ্যা দিন।',
      );
    }

    if (number < 0) {
      throw FormatException(
        '$fieldName ${index + 1} নম্বর ঘরে ঋণাত্মক সংখ্যা দেওয়া যাবে না।',
      );
    }

    return number;
  }
}