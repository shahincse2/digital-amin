import 'package:digital_amin/core/constants/land_constants.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/widgets.dart';

import '../models/land_shape_measurement.dart';
import '../models/measurement_input.dart';
import '../models/measurement_input_group.dart';
import '../models/measurement_method.dart';
import '../services/area_fill_solver.dart';
import '../services/land_calculation_service.dart';
import '../services/shape_inputs.dart';

/// "মোট জমি" জানা থাকলে একটি ফাঁকা মাপের ঘর নিজে ভরে দেয়।
///
/// নিয়ম: মোট জমি থেকে বাকি অংশগুলোর ক্ষেত্রফল বাদ দিলে যা থাকে, সেটা পূরণ করতে
/// যে অংশের ঠিক একটি মাপ ফাঁকা সেটা বের করে। এমন অংশ ঠিক একটা না হলে কিছু ভরে না।
///
/// যে ঘর অ্যাপ ভরেছে সেটা মনে রাখে। ইউজার সেই ঘরের লেখা বদলালে ঘরটা ইউজারের হয়ে যায়,
/// আর অ্যাপ তাতে হাত দেয় না। ইউজারের ঘর না বদলালে অ্যাপের ভরা ঘর আবার নতুন করে হিসাব হয়।
class AreaAutoFill {
  /// অ্যাপের ভরা ঘর ও তাতে ঠিক কোন লেখাগুলো বসানো হয়েছিল।
  final Map<MeasurementInput, _FieldText> _filled = {};

  /// ভরা ঘরগুলোকে ইউজারের ঘর ধরে (লেখা থাকে, তবে আর বদলায় না)।
  void forget() => _filled.clear();

  /// সব অংশের [parts] দেখে ঘর ভরে বা আগের ভরা ঘর মোছে।
  ///
  /// [targetSquareFeet] না থাকলে (`null`) অ্যাপের ভরা সব ঘর মুছে যায়।
  void apply({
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
    if (feet == null) return _clear();

    _write(part.groups[candidateGroup].inputs.first, _fieldText(feet, method));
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

  void _write(MeasurementInput input, _FieldText text) {
    _set(input.primaryController, text.primary);
    _set(input.secondaryController, text.secondary);
    _set(input.inchController, text.inch);
    _filled[input] = text;
  }

  void _clear() {
    for (final input in _filled.keys) {
      _set(input.primaryController, '');
      _set(input.secondaryController, '');
      _set(input.inchController, '');
    }
    _filled.clear();
  }

  static void _set(TextEditingController controller, String text) {
    if (controller.text != text) controller.text = text;
  }

  /// ফুটের মাপকে ঘরগুলোর লেখায় ভাঙে (০.১ ইঞ্চি পর্যন্ত)।
  ///
  /// - ফুট: ফুট + ইঞ্চি (যেমন ৩২ ফুট ০.৪ ইঞ্চি)
  /// - গুনিয়া: দশমিকসহ লিংক + ১২ এর কম ইঞ্চি (যেমন ৩.২ লিংক ০.৪ ইঞ্চি)
  /// - নল: নল + হাত + ইঞ্চি
  static _FieldText _fieldText(double feet, MeasurementMethod method) {
    // সব হিসাব ০.১ ইঞ্চির পূর্ণসংখ্যায়, যাতে দশমিকের ভুল না জমে।
    final tenths = (feet * LandConstants.inchesPerFoot * 10).round();
    const tenthsPerFoot = 120;

    switch (method) {
      case MeasurementMethod.feet:
        return _FieldText(
          primary: _number(tenths ~/ tenthsPerFoot),
          secondary: _tenths(tenths % tenthsPerFoot),
        );
      case MeasurementMethod.guniya:
        // ইঞ্চির ঘরে ১২ এর কম থাকে; পূর্ণ ফুট দশমিকসহ লিংকে যায় (১ ফুট = ০.১ লিংক)।
        final wholeFeet = tenths ~/ tenthsPerFoot;
        return _FieldText(
          primary: _decimal(wholeFeet / LandConstants.feetPerGuniya),
          inch: _tenths(tenths % tenthsPerFoot),
        );
      case MeasurementMethod.nol:
        const tenthsPerNol = 720; // ৬ ফুট
        const tenthsPerHat = 180; // ১৮ ইঞ্চি
        final rest = tenths % tenthsPerNol;
        return _FieldText(
          primary: _number(tenths ~/ tenthsPerNol),
          secondary: _number(rest ~/ tenthsPerHat),
          inch: _tenths(rest % tenthsPerHat),
        );
    }
  }

  /// পূর্ণসংখ্যা লেখা; শূন্য হলে ফাঁকা (ঘর ফাঁকা থাকাই ভালো)।
  static String _number(int value) => value == 0 ? '' : '$value'.localized;

  /// ০.১ এককের সংখ্যা ([tenths] ÷ ১০); শূন্য হলে ফাঁকা।
  static String _tenths(int tenths) => _decimal(tenths / 10);

  /// ২ দশমিক পর্যন্ত, শেষের শূন্য ছাড়া; শূন্য হলে ফাঁকা।
  static String _decimal(double value) {
    var text = value.toStringAsFixed(2);
    if (text.contains('.')) {
      text = text
          .replaceFirst(RegExp(r'0+$'), '')
          .replaceFirst(RegExp(r'\.$'), '');
    }
    return text == '0' ? '' : text.localized;
  }
}

/// ঘরের তিনটি লেখা (প্রথম, দ্বিতীয়, ইঞ্চি)।
class _FieldText {
  const _FieldText({this.primary = '', this.secondary = '', this.inch = ''});

  final String primary;
  final String secondary;
  final String inch;

  /// ঘরে এখনও ঠিক এই লেখাগুলোই আছে কি না।
  bool matches(MeasurementInput input) =>
      input.primaryController.text == primary &&
      input.secondaryController.text == secondary &&
      input.inchController.text == inch;
}
