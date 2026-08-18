import 'package:flutter/material.dart';

import '../models/land_shape.dart';
import '../models/land_shape_measurement.dart';
import '../models/measurement_input.dart';
import '../models/measurement_input_group.dart';
import '../models/measurement_method.dart';
import 'calculator_input_field_card.dart';
import 'measurement_input_field_with_button.dart';

class MeasurementCardSection extends StatefulWidget {
  const MeasurementCardSection({
    super.key,
    required this.measurementMethod,
    required this.landShape,
    required this.onInputsChanged,
  });

  final MeasurementMethod measurementMethod;
  final LandShape landShape;

  final void Function(
      List<MeasurementInput> lengthInputs,
      List<MeasurementInput> widthInputs,
      ) onInputsChanged;

  @override
  State<MeasurementCardSection> createState() =>
      MeasurementCardSectionState();
}

class MeasurementCardSectionState extends State<MeasurementCardSection> {
  // =========================================================
  // Input Lists
  // =========================================================

  final List<MeasurementInput> lengthInputs = [];
  final List<MeasurementInput> widthInputs = [];

  late List<MeasurementInputGroup> inputGroups;

  // =========================================================
  // Current Measurement
  // =========================================================

  LandShapeMeasurement get measurement {
    return LandShapeMeasurement(
      shape: widget.landShape,
      groups: List<MeasurementInputGroup>.unmodifiable(
        inputGroups,
      ),
    );
  }

  // =========================================================
  // Init
  // =========================================================

  @override
  void initState() {
    super.initState();

    _createGroups();
    _syncLegacyInputs();
    _addListeners();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      _notifyInputsChanged();
    });
  }

  // =========================================================
  // Create Groups
  // =========================================================

  void _createGroups() {
    inputGroups = [];

    switch (widget.landShape) {
    // =====================================================
    // Rectangle
    // =====================================================

      case LandShape.rectangle:
        inputGroups = [
          MeasurementInputGroup(
            title: 'দৈর্ঘ্য',
          ),
          MeasurementInputGroup(
            title: 'প্রস্থ',
          ),
        ];
        break;

    // =====================================================
    // Square
    // =====================================================

      case LandShape.square:
        inputGroups = [
          MeasurementInputGroup(
            title: 'এক পাশ',
          ),
        ];
        break;

    // =====================================================
    // Triangle
    // =====================================================

      case LandShape.triangle:
        inputGroups = [
          MeasurementInputGroup(
            title: 'ভূমি',
          ),
          MeasurementInputGroup(
            title: 'উচ্চতা',
          ),
        ];
        break;

    // =====================================================
    // Trapezium
    // =====================================================

      case LandShape.trapezium:
        inputGroups = [
          MeasurementInputGroup(
            title: 'প্রথম সমান্তরাল বাহু',
          ),
          MeasurementInputGroup(
            title: 'দ্বিতীয় সমান্তরাল বাহু',
          ),
          MeasurementInputGroup(
            title: 'উচ্চতা',
          ),
        ];
        break;

    // =====================================================
    // Circle
    // =====================================================

      case LandShape.circle:
        inputGroups = [
          MeasurementInputGroup(
            title: 'ব্যাসার্ধ',
          ),
        ];
        break;

    // =====================================================
    // Polygon
    // =====================================================

      case LandShape.polygon:
        inputGroups = [
          MeasurementInputGroup(
            title: 'বাহু',
          ),
        ];
        break;
    }
  }

  // =========================================================
  // Widget Update
  // =========================================================

  @override
  void didUpdateWidget(covariant MeasurementCardSection oldWidget,) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.measurementMethod !=
        widget.measurementMethod ||
        oldWidget.landShape != widget.landShape) {
      _clearInputs();

      _createGroups();
      _syncLegacyInputs();
      _addListeners();

      _notifyInputsChanged();
    }
  }

  // =========================================================
  // Listeners
  // =========================================================

  void _addListeners() {
    for (final group in inputGroups) {
      for (final input in group.inputs) {
        _addInputListeners(input);
      }
    }
  }

  void _addInputListeners(MeasurementInput input,) {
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

  void _removeInputListeners(MeasurementInput input,) {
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
    _syncLegacyInputs();

    widget.onInputsChanged(
      lengthInputs,
      widthInputs,
    );
  }

  void notifyMeasurementChanged() {
    _notifyInputsChanged();
  }

  // =========================================================
  // Reset
  // =========================================================

  void resetInputs() {
    _clearInputs();

    _createGroups();
    _syncLegacyInputs();
    _addListeners();

    _notifyInputsChanged();

    if (mounted) {
      setState(() {});
    }
  }

  // =========================================================
  // Clear
  // =========================================================

  void _clearInputs() {
    final disposed = <MeasurementInput>{};

    for (final group in inputGroups) {
      for (final input in group.inputs) {
        if (disposed.add(input)) {
          _removeInputListeners(input);
          input.dispose();
        }
      }
    }

    lengthInputs.clear();
    widthInputs.clear();
  }

  // =========================================================
  // Add Input
  // =========================================================

  void _addGroupInput(MeasurementInputGroup group,) {
    final input = MeasurementInput();

    _addInputListeners(input);

    setState(() {
      group.inputs.add(input);
    });

    _syncLegacyInputs();
    _notifyInputsChanged();
  }

  // =========================================================
  // Remove Input
  // =========================================================

  void _removeGroupInput(MeasurementInputGroup group,
      int index,) {
    if (group.inputs.length <= 1) {
      return;
    }

    final input = group.inputs.removeAt(index);

    _removeInputListeners(input);
    input.dispose();

    setState(() {});

    _syncLegacyInputs();
    _notifyInputsChanged();
  }

  // =========================================================
  // Sync Legacy Inputs
  //
  // CalculatorScreen / History-এর পুরোনো structure
  // compatibility রাখার জন্য।
  // =========================================================

  void _syncLegacyInputs() {
    lengthInputs.clear();
    widthInputs.clear();

    switch (widget.landShape) {
    // =====================================================
    // Rectangle
    // =====================================================

      case LandShape.rectangle:
        if (inputGroups.isNotEmpty) {
          lengthInputs.addAll(
            inputGroups[0].inputs,
          );
        }

        if (inputGroups.length > 1) {
          widthInputs.addAll(
            inputGroups[1].inputs,
          );
        }
        break;

    // =====================================================
    // Square
    // =====================================================

      case LandShape.square:
        if (inputGroups.isNotEmpty) {
          lengthInputs.addAll(
            inputGroups[0].inputs,
          );
        }
        break;

    // =====================================================
    // Triangle
    // =====================================================

      case LandShape.triangle:
        if (inputGroups.isNotEmpty) {
          lengthInputs.addAll(
            inputGroups[0].inputs,
          );
        }

        if (inputGroups.length > 1) {
          widthInputs.addAll(
            inputGroups[1].inputs,
          );
        }
        break;

    // =====================================================
    // Trapezium
    // =====================================================

      case LandShape.trapezium:
        if (inputGroups.isNotEmpty) {
          lengthInputs.addAll(
            inputGroups[0].inputs,
          );
        }

        if (inputGroups.length > 2) {
          widthInputs.addAll(
            inputGroups[2].inputs,
          );
        }
        break;

    // =====================================================
    // Circle
    // =====================================================

      case LandShape.circle:
        if (inputGroups.isNotEmpty) {
          lengthInputs.addAll(
            inputGroups[0].inputs,
          );
        }
        break;

    // =====================================================
    // Polygon
    // =====================================================

      case LandShape.polygon:
        if (inputGroups.isNotEmpty) {
          lengthInputs.addAll(
            inputGroups[0].inputs,
          );
        }
        break;
    }
  }

  // =========================================================
  // Build Group
  // =========================================================

  Widget _buildGroup(MeasurementInputGroup group,) {
    final method = widget.measurementMethod;

    return CalculatorInputFieldCard(
      lengthTitle: '${group.title} (${method.shortLabel})',
      items: List.generate(
        group.inputs.length,
            (index) {
          final isLast =
              index == group.inputs.length - 1;

          return Padding(
            padding: EdgeInsets.only(
              bottom: isLast ? 0 : 12,
            ),
            child: MeasurementInputFieldWithButton(
              measurementMethod: method,
              input: group.inputs[index],
              isAddButton: isLast,
              onPressed: () {
                if (isLast) {
                  _addGroupInput(group);
                } else {
                  _removeGroupInput(
                    group,
                    index,
                  );
                }
              },
            ),
          );
        },
      ),
    );
  }

  // =========================================================
  // Build
  // =========================================================

  @override
  Widget build(BuildContext context,) {
    return Column(
      children: [
        for (int i = 0; i < inputGroups.length; i++) ...[
          _buildGroup(inputGroups[i]),
          if (i < inputGroups.length - 1)
            const SizedBox(height: 16),
        ],
      ],
    );
  }

  // =========================================================
  // Dispose
  // =========================================================

  @override
  void dispose() {
    final disposed = <MeasurementInput>{};

    for (final group in inputGroups) {
      for (final input in group.inputs) {
        if (disposed.add(input)) {
          _removeInputListeners(input);
          input.dispose();
        }
      }
    }

    super.dispose();
  }
}