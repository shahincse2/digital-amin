import 'package:flutter/widgets.dart';

import '../models/land_shape.dart';
import '../models/land_shape_measurement.dart';
import '../models/measurement_input.dart';
import '../models/measurement_input_group.dart';
import '../models/measurement_method.dart';
import '../services/area_fill_solver.dart';
import '../services/land_calculation_service.dart';
import '../services/shape_inputs.dart';
import 'fill_outcome.dart';
import 'measurement_field_text.dart';

/// "মোট জমি" জানা থাকলে একটি ফাঁকা মাপের ঘর নিজে ভরে দেয়।
///
/// নিয়ম: মোট জমি থেকে বাকি অংশগুলোর ক্ষেত্রফল বাদ দিলে যা থাকে, সেটা পূরণ করতে
/// যে অংশের ঠিক একটি মাপ ফাঁকা সেটা বের করে। এমন অংশ ঠিক একটা না হলে কিছু ভরে না।
///
/// যে ঘর অ্যাপ ভরেছে সেটা মনে রাখে। ইউজার সেই ঘরের লেখা বদলালে ঘরটা ইউজারের হয়ে যায়,
/// আর অ্যাপ তাতে হাত দেয় না। ইউজারের ঘর না বদলালে অ্যাপের ভরা ঘর আবার নতুন করে হিসাব হয়।
class AreaAutoFill {
  /// অ্যাপের ভরা ঘর ও তাতে ঠিক কোন লেখাগুলো বসানো হয়েছিল।
  final Map<MeasurementInput, MeasurementFieldText> _filled = {};

  /// ভরা ঘরগুলোকে ইউজারের ঘর ধরে (লেখা থাকে, তবে আর বদলায় না)।
  void forget() => _filled.clear();

  /// সব অংশের [parts] দেখে ঘর ভরে বা আগের ভরা ঘর মোছে।
  ///
  /// [targetSquareFeet] না থাকলে (`null`) অ্যাপের ভরা সব ঘর মুছে যায়।
  FillOutcome apply({
    required List<LandShapeMeasurement> parts,
    required MeasurementMethod method,
    required LandCalculationService service,
    required double? targetSquareFeet,
  }) {
    final current = <MeasurementInput>{
      for (final part in parts)
        for (final group in part.groups) ...group.inputs,
    };
    _filled.removeWhere(
      (input, text) => !current.contains(input) || !text.matches(input),
    );

    final target = targetSquareFeet;
    if (target == null || target <= 0) return _clear();

    var candidates = 0;
    var candidatePart = -1;
    var candidateGroup = -1;
    var others = 0.0;

    for (var p = 0; p < parts.length; p++) {
      final part = parts[p];
      final unknown = [
        for (var g = 0; g < part.groups.length; g++)
          if (_isUnknown(part.groups[g])) g,
      ];
      if (unknown.length == 1 &&
          AreaFillSolver.supports(part.shape, part.groups.length)) {
        candidates++;
        candidatePart = p;
        candidateGroup = unknown.single;
        continue;
      }
      final area = _areaOrNull(service, part, method);
      if (area == null) return _clear();
      others += area;
    }
    if (candidates != 1) return _clear();

    final part = parts[candidatePart];
    final known = <double?>[];
    for (var g = 0; g < part.groups.length; g++) {
      if (g == candidateGroup) {
        known.add(null);
        continue;
      }
      try {
        known.add(ShapeInputs.sumOf(part.groups[g].inputs, method));
      } on FormatException {
        return _clear();
      }
    }

    final feet = AreaFillSolver.solve(
      shape: part.shape,
      known: known,
      squareFeet: target - others,
    );
    if (feet == null) {
      final outcome = _misfit(part.shape, known, remaining: target - others);
      _clear();
      // বাহু দিয়ে এত বড় জমি না হলেও সবচেয়ে কাছের কর্ণ বসাই, ইউজার ফুট/ইঞ্চি
      // বাড়িয়ে-কমিয়ে ঠিক করে নিতে পারবে।
      if (outcome.status == FillStatus.tooLarge) {
        final nearest = AreaFillSolver.peakDiagonal(known);
        if (nearest != null) {
          _write(
            part.groups[candidateGroup].inputs.first,
            MeasurementFieldText.fromFeet(nearest, method),
          );
        }
      }
      return outcome;
    }

    _write(
      part.groups[candidateGroup].inputs.first,
      MeasurementFieldText.fromFeet(feet, method),
    );
    return _filledOutcome(part.shape, known, target - others);
  }

  /// সর্বোচ্চ ক্ষেত্রফল জমির চেয়ে এত বর্গফুটের বেশি হলে সতর্ক করা হয়।
  ///
  /// শতাংশ নয়, নির্দিষ্ট বর্গফুট, যাতে বড় জমিতে সীমা বেড়ে না যায়। ১০ বর্গফুট ≈ ০.০২৩ শতক।
  static const double toleranceSquareFeet = 10;

  /// ঘর ভরা হয়ে গেলে ফল: বাহুগুলো মোট জমির তুলনায় অনেক বড় হলে সতর্কতাসহ।
  static FillOutcome _filledOutcome(
    LandShape shape,
    List<double?> known,
    double remaining,
  ) {
    if (shape == LandShape.rectangle) {
      final max = AreaFillSolver.maxArea(known);
      if (max != null && max - remaining > toleranceSquareFeet) {
        return FillOutcome(
          FillStatus.skewed,
          limitSquareFeet: max,
          targetSquareFeet: remaining,
        );
      }
    }
    return const FillOutcome(FillStatus.filled);
  }

  /// ঘর না ভরতে পারার কারণ: মাপ ভুল (শূন্য) হলে চুপ, নইলে মেলে না বলে।
  static FillOutcome _misfit(
    LandShape shape,
    List<double?> known, {
    required double remaining,
  }) {
    if (known.any((value) => value != null && value <= 0)) {
      return FillOutcome.idle;
    }
    if (shape == LandShape.rectangle && remaining > 0) {
      final max = AreaFillSolver.maxArea(known);
      if (max != null && remaining > max) {
        return FillOutcome(
          FillStatus.tooLarge,
          limitSquareFeet: max,
          targetSquareFeet: remaining,
        );
      }
      final min = AreaFillSolver.minArea(known);
      if (min != null && remaining < min) {
        return FillOutcome(FillStatus.tooSmall, limitSquareFeet: min);
      }
    }
    return const FillOutcome(FillStatus.noFit);
  }

  bool _isUnknown(MeasurementInputGroup group) {
    final first = group.inputs.first;
    if (!group.inputs.skip(1).every((input) => input.isEmpty)) return false;
    return first.isEmpty || _filled.containsKey(first);
  }

  double? _areaOrNull(
    LandCalculationService service,
    LandShapeMeasurement part,
    MeasurementMethod method,
  ) {
    try {
      return service.calculateShapeArea(measurement: part, method: method);
    } on FormatException {
      return null;
    } on ArgumentError {
      return null;
    }
  }

  void _write(MeasurementInput input, MeasurementFieldText text) {
    _set(input.primaryController, text.primary);
    _set(input.secondaryController, text.secondary);
    _set(input.inchController, text.inch);
    _filled[input] = text;
  }

  FillOutcome _clear([FillOutcome outcome = FillOutcome.idle]) {
    for (final input in _filled.keys) {
      _set(input.primaryController, '');
      _set(input.secondaryController, '');
      _set(input.inchController, '');
    }
    _filled.clear();
    return outcome;
  }

  static void _set(TextEditingController controller, String text) {
    if (controller.text != text) controller.text = text;
  }
}
