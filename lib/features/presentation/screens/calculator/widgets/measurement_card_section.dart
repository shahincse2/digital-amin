import 'package:flutter/material.dart';

import '../models/measurement_input.dart';
import '../models/measurement_method.dart';
import 'calculator_input_field_card.dart';
import 'measurement_input_field_with_button.dart';

class MeasurementCardSection extends StatefulWidget {
  const MeasurementCardSection({
    super.key,
    required this.measurementMethod,
    required this.onInputsChanged,
  });

  final MeasurementMethod measurementMethod;

  final void Function(
      List<MeasurementInput> lengthInputs,
      List<MeasurementInput> widthInputs,
      ) onInputsChanged;

  @override
  MeasurementCardSectionState createState() =>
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

  // =========================================================
  // Init
  // =========================================================

  @override
  void initState() {
    super.initState();

    _addListeners();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      _notifyInputsChanged();
    });
  }

  // =========================================================
  // Method Change
  // =========================================================

  @override
  void didUpdateWidget(
      covariant MeasurementCardSection oldWidget,
      ) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.measurementMethod !=
        widget.measurementMethod) {
      _resetInputsForMethodChange();
    }
  }

  // =========================================================
  // Add Listeners
  // =========================================================

  void _addListeners() {
    for (final input in lengthInputs) {
      _addInputListeners(input);
    }

    for (final input in widthInputs) {
      _addInputListeners(input);
    }
  }

  void _addInputListeners(
      MeasurementInput input,
      ) {
    input.primaryController.addListener(
      _notifyInputsChanged,
    );

    input.secondaryController.addListener(
      _notifyInputsChanged,
    );

    input.inchController.addListener(
      _notifyInputsChanged,
    );
  }

  // =========================================================
  // Remove Listeners
  // =========================================================

  void _removeInputListeners(
      MeasurementInput input,
      ) {
    input.primaryController.removeListener(
      _notifyInputsChanged,
    );

    input.secondaryController.removeListener(
      _notifyInputsChanged,
    );

    input.inchController.removeListener(
      _notifyInputsChanged,
    );
  }

  // =========================================================
  // Notify Parent
  // =========================================================

  void _notifyInputsChanged() {
    widget.onInputsChanged(
      lengthInputs,
      widthInputs,
    );
  }

  // =========================================================
  // Reset
  // =========================================================

  void resetInputs() {
    _clearInputs();

    _notifyInputsChanged();
  }

  // =========================================================
  // Reset When Measurement Method Changes
  // =========================================================

  void _resetInputsForMethodChange() {
    _clearInputs();

    _notifyInputsChanged();
  }

  // =========================================================
  // Clear All Inputs
  // =========================================================

  void _clearInputs() {
    for (final input in lengthInputs) {
      _removeInputListeners(input);
      input.dispose();
    }

    for (final input in widthInputs) {
      _removeInputListeners(input);
      input.dispose();
    }

    setState(() {
      lengthInputs
        ..clear()
        ..add(
          MeasurementInput(),
        );

      widthInputs
        ..clear()
        ..add(
          MeasurementInput(),
        );
    });

    _addListeners();
  }

  // =========================================================
  // Length
  // =========================================================

  void _addLengthInput() {
    final input = MeasurementInput();

    _addInputListeners(input);

    setState(() {
      lengthInputs.add(input);
    });

    _notifyInputsChanged();
  }

  void _removeLengthInput(
      int index,
      ) {
    if (lengthInputs.length <= 1) {
      return;
    }

    final input = lengthInputs.removeAt(index);

    _removeInputListeners(input);
    input.dispose();

    setState(() {});

    _notifyInputsChanged();
  }

  // =========================================================
  // Width
  // =========================================================

  void _addWidthInput() {
    final input = MeasurementInput();

    _addInputListeners(input);

    setState(() {
      widthInputs.add(input);
    });

    _notifyInputsChanged();
  }

  void _removeWidthInput(
      int index,
      ) {
    if (widthInputs.length <= 1) {
      return;
    }

    final input = widthInputs.removeAt(index);

    _removeInputListeners(input);
    input.dispose();

    setState(() {});

    _notifyInputsChanged();
  }

  // =========================================================
  // Build Input
  // =========================================================

  Widget _buildInput({
    required MeasurementInput input,
    required int index,
    required bool isLength,
  }) {
    final inputs = isLength
        ? lengthInputs
        : widthInputs;

    final isLast =
        index == inputs.length - 1;

    return Padding(
      padding: EdgeInsets.only(
        bottom: isLast ? 0 : 12,
      ),
      child: MeasurementInputFieldWithButton(
        measurementMethod:
        widget.measurementMethod,
        input: input,
        isAddButton: isLast,
        onPressed: () {
          if (isLength) {
            if (isLast) {
              _addLengthInput();
            } else {
              _removeLengthInput(index);
            }
          } else {
            if (isLast) {
              _addWidthInput();
            } else {
              _removeWidthInput(index);
            }
          }
        },
      ),
    );
  }

  // =========================================================
  // Build
  // =========================================================

  @override
  Widget build(
      BuildContext context,
      ) {
    final method =
        widget.measurementMethod;

    return Column(
      children: [
        // ===================================================
        // Length
        // ===================================================

        CalculatorInputFieldCard(
          lengthTitle:
          'দৈর্ঘ্য (${method.shortLabel})',
          items: List.generate(
            lengthInputs.length,
                (index) {
              return _buildInput(
                input: lengthInputs[index],
                index: index,
                isLength: true,
              );
            },
          ),
        ),

        const SizedBox(height: 16),

        // ===================================================
        // Width
        // ===================================================

        CalculatorInputFieldCard(
          lengthTitle:
          'প্রস্থ (${method.shortLabel})',
          items: List.generate(
            widthInputs.length,
                (index) {
              return _buildInput(
                input: widthInputs[index],
                index: index,
                isLength: false,
              );
            },
          ),
        ),
      ],
    );
  }

  // =========================================================
  // Dispose
  // =========================================================

  @override
  void dispose() {
    for (final input in lengthInputs) {
      _removeInputListeners(input);
      input.dispose();
    }

    for (final input in widthInputs) {
      _removeInputListeners(input);
      input.dispose();
    }

    super.dispose();
  }
}