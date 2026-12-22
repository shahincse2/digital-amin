import 'package:digital_amin/core/clock/clock_provider.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/core/utils/number_parser.dart';
import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/core/settings/settings_provider.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_measurement_section.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape_measurement.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/target_area_unit.dart';
import 'package:digital_amin/features/presentation/screens/calculator/utils/area_auto_fill.dart';
import 'package:digital_amin/features/presentation/screens/calculator/utils/fill_outcome.dart';
import 'package:digital_amin/features/presentation/screens/calculator/services/calculation_mapper.dart';
import 'package:digital_amin/features/presentation/screens/calculator/services/land_calculation_service.dart';
import 'package:digital_amin/features/presentation/screens/calculator/state/calculation_outcome.dart';
import 'package:digital_amin/features/presentation/screens/calculator/state/calculator_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// প্রতিটি ক্যালকুলেটর স্ক্রিনের নিজস্ব অবস্থার চাবি।
///
/// নিচের বার থেকে খোলা ক্যালকুলেটর আর প্লট থেকে খোলা ক্যালকুলেটর যেন
/// একই অবস্থা ভাগ না করে, তাই প্রতিটি স্ক্রিন নিজের একটি চাবি বানায়।
final class CalculatorScopeId {}

final calculatorControllerProvider = NotifierProvider.autoDispose
    .family<CalculatorController, CalculatorState, CalculatorScopeId>(
      CalculatorController.new,
    );

class CalculatorController extends Notifier<CalculatorState> {
  CalculatorController(this.scope);

  final CalculatorScopeId scope;

  LandCalculationService get _service =>
      LandCalculationService(units: ref.read(landUnitSystemProvider));

  /// ফর্মগুলো থেকে আসা সর্বশেষ মাপ। এটি পর্দায় দেখানো হয় না, তাই state-এর
  /// অংশ নয়; ফলে লেখার সময় স্ক্রিন বারবার rebuild হয় না।
  final Map<int, LandShapeMeasurement> _measurements = {};
  int _nextPartId = 0;

  /// "মোট জমি থেকে মাপ" মোডে ফাঁকা ঘর ভরার কাজ।
  final AreaAutoFill _autoFill = AreaAutoFill();

  /// ইউজারের লেখা মোট জমি (বেছে নেওয়া এককে); না থাকলে বা ভুল হলে `null`।
  double? _targetValue;

  /// অ্যাপ নিজে ঘর ভরছে; এ সময় ঘরের পরিবর্তন আবার হিসাব চালু করবে না।
  bool _filling = false;

  @override
  CalculatorState build() {
    return CalculatorState(
      method: MeasurementMethod.feet,
      parts: [_newPart(LandShape.rectangle)],
    );
  }

  CalculatorPart _newPart(LandShape shape) {
    return CalculatorPart(id: _nextPartId++, shape: shape);
  }

  void selectMethod(MeasurementMethod method) {
    if (state.method == method) return;
    // মাধ্যম বদলালে সব ঘর নতুন করে তৈরি হয়; নতুন মাপ আসা পর্যন্ত পুরোনোগুলো রাখা যাবে না।
    _measurements.clear();
    _autoFill.forget();
    state = state.copyWith(method: method, fillOutcome: FillOutcome.idle);
  }

  /// "মোট জমি থেকে মাপ" মোড চালু বা বন্ধ। বন্ধ করলে ভরা মাপ থেকে যায়, তবে মোট জমি ভুলে যায়।
  void setFillMode({required bool enabled}) {
    if (state.fillMode == enabled) return;
    state = state.copyWith(fillMode: enabled, fillOutcome: FillOutcome.idle);
    if (enabled) {
      _runFill();
    } else {
      _targetValue = null;
      _autoFill.forget();
    }
  }

  /// মোট জমির ঘরে লেখা বদলালে ডাকা হয়।
  void setTargetText(String text) {
    final value = NumberParser.tryParse(text);
    _targetValue = value != null && value > 0 ? value : null;
    _runFill();
  }

  void selectTargetUnit(TargetAreaUnit unit) {
    if (state.targetUnit == unit) return;
    state = state.copyWith(targetUnit: unit);
    _runFill();
  }

  /// মোট জমি থেকে ফাঁকা ঘর ভরে। সব অংশের মাপ না আসা পর্যন্ত কিছু করে না।
  void _runFill() {
    if (!state.fillMode || _filling) return;
    final parts = <LandShapeMeasurement>[];
    for (final part in state.parts) {
      final measurement = _measurements[part.id];
      if (measurement == null) return;
      parts.add(measurement);
    }

    final value = _targetValue;
    final units = ref.read(landUnitSystemProvider);
    _filling = true;
    final FillOutcome outcome;
    try {
      outcome = _autoFill.apply(
        parts: parts,
        method: state.method,
        service: LandCalculationService(units: units),
        targetSquareFeet: value == null
            ? null
            : value * state.targetUnit.squareFeetPerUnit(units),
      );
    } finally {
      _filling = false;
    }
    if (state.fillOutcome != outcome) {
      state = state.copyWith(fillOutcome: outcome);
    }
  }

  void selectShape(int partId, LandShape shape) {
    _measurements.remove(partId);
    state = state.copyWith(
      parts: [
        for (final part in state.parts)
          if (part.id == partId) part.copyWith(shape: shape) else part,
      ],
    );
  }

  void addPart(LandShape shape) {
    state = state.copyWith(parts: [...state.parts, _newPart(shape)]);
  }

  void removePart(int partId) {
    if (state.parts.length <= 1) return;
    _measurements.remove(partId);
    state = state.copyWith(
      parts: state.parts.where((part) => part.id != partId).toList(),
    );
    _runFill();
  }

  /// ফর্ম থেকে নতুন মাপ এলে মনে রাখে। স্ক্রিন rebuild করে না।
  void updateMeasurement(int partId, LandShapeMeasurement measurement) {
    _measurements[partId] = measurement;
    _runFill();
  }

  /// সব ঘর ফাঁকা করে একটি অংশ রাখে। প্রথম অংশের আকৃতি ও মোড (যেমন "৪ বাহু + কর্ণ") থাকে।
  void reset() {
    _measurements.clear();
    _autoFill.forget();
    state = state.copyWith(
      parts: [state.parts.first],
      fillOutcome: FillOutcome.idle,
      resetCount: state.resetCount + 1,
    );
  }

  CalculationOutcome calculate() {
    final measurements = [
      for (final part in state.parts)
        _measurements[part.id] ??
            LandShapeMeasurement(shape: part.shape, groups: const []),
    ];

    try {
      final areas = <double>[];
      for (var i = 0; i < measurements.length; i++) {
        final measurement = measurements[i];
        if (!measurement.hasInput) {
          return CalculationFailure(_emptyMessage(i, measurement.shape));
        }
        areas.add(
          _service.calculateShapeArea(
            measurement: measurement,
            method: state.method,
          ),
        );
      }

      final section = LandMeasurementSection(parts: measurements);
      final result = _service.calculateAll(
        measurements: measurements,
        method: state.method,
      );
      final now = ref.read(clockProvider)();

      return CalculationSuccess(
        method: state.method,
        result: result,
        sectionAreas: areas,
        section: section,
        history: buildHistory(
          id: now.microsecondsSinceEpoch.toString(),
          createdAt: now,
          method: state.method,
          result: result,
          section: section,
        ),
      );
    } on FormatException catch (error) {
      return CalculationFailure(error.message);
    } on ArgumentError catch (error) {
      return CalculationFailure(
        error.message?.toString() ?? appL10n.errInputInvalid,
      );
    } catch (error, stackTrace) {
      debugPrint('CALCULATION ERROR: $error\n$stackTrace');
      return CalculationFailure(appL10n.errCalcFailed);
    }
  }

  String _emptyMessage(int index, LandShape shape) {
    if (shape == LandShape.polygon) {
      return appL10n.errPolygonEmpty;
    }
    return appL10n.errPartEmpty('${index + 1}'.localized, shape.label);
  }
}
