import 'package:flutter/material.dart';

import '../models/measurement_input.dart';
import '../models/measurement_method.dart';
import 'calculator_input_field_card.dart';
import 'measurement_input_field_with_button.dart';

class MeasurementCardSection extends StatefulWidget {
  const MeasurementCardSection({
    super.key,
    required this.measurementMethod,
    this.onInputsChanged,
  });

  final MeasurementMethod measurementMethod;

  final void Function(
      List<MeasurementInput> lengthInputs,
      List<MeasurementInput> widthInputs,
      )? onInputsChanged;

  @override
  State<MeasurementCardSection> createState() =>
      MeasurementCardSectionState();
}

class MeasurementCardSectionState
    extends State<MeasurementCardSection> {
  final List<MeasurementInput> lengthInputs = [
    MeasurementInput(),
  ];

  final List<MeasurementInput> widthInputs = [
    MeasurementInput(),
  ];

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _notifyInputsChanged();
    });
  }

  // =========================
  // Notify Parent
  // =========================

  void _notifyInputsChanged() {
    widget.onInputsChanged?.call(
      lengthInputs,
      widthInputs,
    );
  }

  // =========================
  // Reset Inputs
  // =========================

  void resetInputs() {
    for (final input in lengthInputs) {
      input.dispose();
    }

    for (final input in widthInputs) {
      input.dispose();
    }

    setState(() {
      lengthInputs
        ..clear()
        ..add(MeasurementInput());

      widthInputs
        ..clear()
        ..add(MeasurementInput());
    });

    _notifyInputsChanged();
  }

  // =========================
  // Measurement Method Change
  // =========================

  @override
  void didUpdateWidget(
      covariant MeasurementCardSection oldWidget,
      ) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.measurementMethod !=
        widget.measurementMethod) {
      resetInputs();
    }
  }

  // =========================
  // Length
  // =========================

  void _addLengthInput() {
    setState(() {
      lengthInputs.add(
        MeasurementInput(),
      );
    });

    _notifyInputsChanged();
  }

  void _removeLengthInput(int index) {
    if (lengthInputs.length <= 1) {
      return;
    }

    final input = lengthInputs[index];

    setState(() {
      lengthInputs.removeAt(index);
    });

    input.dispose();

    _notifyInputsChanged();
  }

  // =========================
  // Width
  // =========================

  void _addWidthInput() {
    setState(() {
      widthInputs.add(
        MeasurementInput(),
      );
    });

    _notifyInputsChanged();
  }

  void _removeWidthInput(int index) {
    if (widthInputs.length <= 1) {
      return;
    }

    final input = widthInputs[index];

    setState(() {
      widthInputs.removeAt(index);
    });

    input.dispose();

    _notifyInputsChanged();
  }

  // =========================
  // Build
  // =========================

  @override
  Widget build(BuildContext context) {
    final method = widget.measurementMethod;

    return Column(
      children: [
        // =========================
        // দৈর্ঘ্য
        // =========================

        CalculatorInputFieldCard(
          lengthTitle:
          'দৈর্ঘ্য (${method.shortLabel})',
          items: List.generate(
            lengthInputs.length,
                (index) {
              final isLast =
                  index == lengthInputs.length - 1;

              return Padding(
                padding: EdgeInsets.only(
                  bottom: isLast ? 0 : 12,
                ),
                child:
                MeasurementInputFieldWithButton(
                  measurementLabel:
                  method.inputLabel,
                  hintText:
                  method.hintText,
                  isAddButton:
                  isLast,
                  controller:
                  lengthInputs[index].controller,
                  onPressed: () {
                    if (isLast) {
                      _addLengthInput();
                    } else {
                      _removeLengthInput(index);
                    }
                  },
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 16),

        // =========================
        // প্রস্থ
        // =========================

        CalculatorInputFieldCard(
          lengthTitle:
          'প্রস্থ (${method.shortLabel})',
          items: List.generate(
            widthInputs.length,
                (index) {
              final isLast =
                  index == widthInputs.length - 1;

              return Padding(
                padding: EdgeInsets.only(
                  bottom: isLast ? 0 : 12,
                ),
                child:
                MeasurementInputFieldWithButton(
                  measurementLabel:
                  method.inputLabel,
                  hintText:
                  method.hintText,
                  isAddButton:
                  isLast,
                  controller:
                  widthInputs[index].controller,
                  onPressed: () {
                    if (isLast) {
                      _addWidthInput();
                    } else {
                      _removeWidthInput(index);
                    }
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // =========================
  // Dispose
  // =========================

  @override
  void dispose() {
    for (final input in lengthInputs) {
      input.dispose();
    }

    for (final input in widthInputs) {
      input.dispose();
    }

    super.dispose();
  }
}