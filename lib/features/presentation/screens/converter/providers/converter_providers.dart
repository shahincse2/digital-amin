import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/core/settings/settings_provider.dart';
import 'package:digital_amin/core/utils/number_parser.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/conversion_result.dart';
import '../models/land_unit.dart';
import '../services/land_converter_service.dart';

/// কনভার্টার স্ক্রিনের অবস্থা।
class ConverterState {
  const ConverterState({
    this.unit = LandUnit.shotok,
    this.input = '',
    this.results = const [],
    this.error,
  });

  final LandUnit unit;
  final String input;
  final List<ConversionResult> results;
  final String? error;
}

/// জমির একক রূপান্তরের হিসাব।
class ConverterNotifier extends Notifier<ConverterState> {
  LandConverterService get _service =>
      LandConverterService(units: ref.read(landUnitSystemProvider));

  /// সেটিংসে বিঘা/কানির সংজ্ঞা বদলালে এই state নতুন করে শুরু হয়।
  @override
  ConverterState build() {
    ref.watch(landUnitSystemProvider);
    return const ConverterState();
  }

  void updateInput(String value) => state = _compute(state.unit, value);

  /// একক বদলায়। ঘরে সংখ্যা থাকলে সেটাও নতুন এককে বদলে যায়।
  void selectUnit(LandUnit unit) {
    if (state.unit == unit) return;

    final old = NumberParser.tryParse(state.input);
    var input = state.input;

    if (old != null) {
      final converted = _service.convert(value: old, fromUnit: state.unit);
      for (final result in converted) {
        if (result.unit == unit) {
          input = _format(result.value);
          break;
        }
      }
    }

    state = _compute(unit, input);
  }

  void reset() => state = const ConverterState();

  ConverterState _compute(LandUnit unit, String input) {
    final text = input.trim();
    if (text.isEmpty) return ConverterState(unit: unit, input: input);

    final value = NumberParser.tryParse(text);
    if (value == null) {
      return _failure(unit, input, appL10n.converterErrorInvalid);
    }
    if (value < 0) {
      return _failure(unit, input, appL10n.converterErrorNegative);
    }

    try {
      return ConverterState(
        unit: unit,
        input: input,
        results: _service.convert(value: value, fromUnit: unit),
      );
    } on Object {
      return _failure(unit, input, appL10n.converterErrorFailed);
    }
  }

  ConverterState _failure(LandUnit unit, String input, String message) {
    return ConverterState(unit: unit, input: input, error: message);
  }

  String _format(double value) {
    if (value == value.roundToDouble()) return value.toInt().toString();
    return value.toStringAsFixed(4).replaceFirst(RegExp(r'\.?0+$'), '');
  }
}

final converterProvider = NotifierProvider<ConverterNotifier, ConverterState>(
  ConverterNotifier.new,
);
