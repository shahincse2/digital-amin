import 'package:digital_amin/core/clock/clock_provider.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/core/settings/settings_provider.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_measurement_section.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape_measurement.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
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
    state = state.copyWith(method: method);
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
  }

  /// ফর্ম থেকে নতুন মাপ এলে মনে রাখে। স্ক্রিন rebuild করে না।
  void updateMeasurement(int partId, LandShapeMeasurement measurement) {
    _measurements[partId] = measurement;
  }

  /// সব মুছে একটি ফাঁকা আয়তক্ষেত্র দিয়ে নতুন করে শুরু করে।
  void reset() {
    _measurements.clear();
    state = state.copyWith(parts: [_newPart(LandShape.rectangle)]);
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
