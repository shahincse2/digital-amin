import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/material.dart';

import '../models/land_shape.dart';
import '../models/land_shape_measurement.dart';
import '../models/measurement_input.dart';
import '../models/measurement_input_group.dart';
import '../models/measurement_method.dart';
import 'calculator_input_field_card.dart';
import 'measurement_input_field_with_button.dart';
import 'polygon_triangle_controls.dart';

class MeasurementCardSection extends StatefulWidget {
  const MeasurementCardSection({
    super.key,
    required this.measurementMethod,
    required this.landShape,
    required this.onMeasurementChanged,
  });

  final MeasurementMethod measurementMethod;
  final LandShape landShape;

  final void Function(LandShapeMeasurement measurement) onMeasurementChanged;

  @override
  State<MeasurementCardSection> createState() => MeasurementCardSectionState();
}

class MeasurementCardSectionState extends State<MeasurementCardSection> {
  late List<MeasurementInputGroup> inputGroups;

  // =========================================================
  // Rectangle Calculation Mode
  // =========================================================

  bool _isDetailedRectangleMode = false;

  // =========================================================
  // Triangle Calculation Mode
  // =========================================================

  bool _isTriangleHeronMode = false;

  // =========================================================
  // Polygon: কয়টি ত্রিভুজে ভাগ করা হয়েছে
  // =========================================================

  int _polygonTriangleCount = 1;

  // =========================================================
  // Current Measurement
  // =========================================================

  LandShapeMeasurement get measurement {
    return LandShapeMeasurement(
      shape: widget.landShape,
      groups: List<MeasurementInputGroup>.unmodifiable(inputGroups),
    );
  }

  // =========================================================
  // Init
  // =========================================================

  @override
  void initState() {
    super.initState();

    _createGroups();
    _addListeners();

    _notifyMeasurementChangedPostFrame();
  }

  // =========================================================
  // Create Groups
  // =========================================================

  void _createGroups() {
    switch (widget.landShape) {
      // =====================================================
      // Rectangle
      // =====================================================

      case LandShape.rectangle:
        if (_isDetailedRectangleMode) {
          inputGroups = [
            MeasurementInputGroup(title: 'উত্তর আইল'),
            MeasurementInputGroup(title: 'পূর্ব আইল'),
            MeasurementInputGroup(title: 'দক্ষিণ আইল'),
            MeasurementInputGroup(title: 'পশ্চিম আইল'),
            MeasurementInputGroup(title: 'কর্ণ'),
          ];
        } else {
          inputGroups = [
            MeasurementInputGroup(title: 'দৈর্ঘ্য'),
            MeasurementInputGroup(title: 'প্রস্থ'),
          ];
        }
        break;

      // =====================================================
      // Square
      // =====================================================

      case LandShape.square:
        inputGroups = [MeasurementInputGroup(title: 'এক পাশ')];
        break;

      // =====================================================
      // Triangle
      // =====================================================

      case LandShape.triangle:
        if (_isTriangleHeronMode) {
          inputGroups = [
            MeasurementInputGroup(title: 'বাহু ১'),
            MeasurementInputGroup(title: 'বাহু ২'),
            MeasurementInputGroup(title: 'বাহু ৩'),
          ];
        } else {
          inputGroups = [
            MeasurementInputGroup(title: 'ভূমি'),
            MeasurementInputGroup(title: 'উচ্চতা'),
          ];
        }
        break;

      // =====================================================
      // Trapezium
      // =====================================================

      case LandShape.trapezium:
        inputGroups = [
          MeasurementInputGroup(title: 'প্রথম সমান্তরাল বাহু'),
          MeasurementInputGroup(title: 'দ্বিতীয় সমান্তরাল বাহু'),
          MeasurementInputGroup(title: 'উচ্চতা'),
        ];
        break;

      // =====================================================
      // Circle
      // =====================================================

      case LandShape.circle:
        inputGroups = [MeasurementInputGroup(title: 'ব্যাসার্ধ')];
        break;

      // =====================================================
      // Polygon
      // =====================================================

      case LandShape.polygon:
        inputGroups = [
          for (var t = 1; t <= _polygonTriangleCount; t++)
            ..._polygonTriangleGroups(t),
        ];
        break;
    }
  }

  // =========================================================
  // Polygon: একটি ত্রিভুজের ৩টি বাহুর group
  // =========================================================

  List<MeasurementInputGroup> _polygonTriangleGroups(int number) {
    return [
      for (var side = 1; side <= 3; side++)
        MeasurementInputGroup(title: 'ত্রিভুজ $number — বাহু $side'),
    ];
  }

  void _addPolygonTriangle() {
    _polygonTriangleCount++;
    final added = _polygonTriangleGroups(_polygonTriangleCount);

    for (final group in added) {
      group.inputs.forEach(_addInputListeners);
    }

    setState(() => inputGroups.addAll(added));
    _notifyMeasurementChanged();
  }

  void _removePolygonTriangle() {
    if (_polygonTriangleCount <= 1) {
      return;
    }

    final start = inputGroups.length - 3;
    final removed = inputGroups.sublist(start);
    inputGroups.removeRange(start, inputGroups.length);

    for (final group in removed) {
      for (final input in group.inputs) {
        _removeInputListeners(input);
        input.dispose();
      }
    }

    _polygonTriangleCount--;
    setState(() {});
    _notifyMeasurementChanged();
  }

  // =========================================================
  // Rectangle Mode Selector
  // =========================================================

  Widget _buildRectangleModeSelector() {
    if (widget.landShape != LandShape.rectangle) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildModeButton(
              title: 'দৈর্ঘ্য × প্রস্থ',
              selected: !_isDetailedRectangleMode,
              onTap: () {
                if (_isDetailedRectangleMode) {
                  _changeRectangleMode(false);
                }
              },
            ),
          ),
          Expanded(
            child: _buildModeButton(
              title: '৪ বাহু + কর্ণ',
              selected: _isDetailedRectangleMode,
              onTap: () {
                if (!_isDetailedRectangleMode) {
                  _changeRectangleMode(true);
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // Rectangle Mode Button
  // =========================================================

  Widget _buildModeButton({
    required String title,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      selected: selected,
      label: title,
      excludeSemantics: true,
      onTap: onTap,
      child: InkWell(
        borderRadius: BorderRadius.circular(9),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          decoration: BoxDecoration(
            color: selected ? colorScheme.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              fontSize: 16,
              color: selected ? colorScheme.onPrimary : colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  // =========================================================
  // Change Rectangle Mode
  // =========================================================

  void _changeRectangleMode(bool detailed) {
    if (_isDetailedRectangleMode == detailed) {
      return;
    }

    _clearInputs();

    setState(() {
      _isDetailedRectangleMode = detailed;

      _createGroups();
      _addListeners();
    });

    _notifyMeasurementChangedPostFrame();
  }

  // =========================================================
  // Triangle Mode Selector
  // =========================================================

  Widget _buildTriangleModeSelector() {
    if (widget.landShape != LandShape.triangle) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'হিসাবের ধরন',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        SegmentedButton<bool>(
          style: const ButtonStyle(
            minimumSize: WidgetStatePropertyAll(Size.fromHeight(52)),
            textStyle: WidgetStatePropertyAll(TextStyle(fontSize: 15)),
          ),
          segments: const [
            ButtonSegment<bool>(
              value: false,
              label: Text('ভূমি + উচ্চতা'),
              icon: Icon(Icons.height, size: 18),
            ),
            ButtonSegment<bool>(
              value: true,
              label: Text('৩ বাহু'),
              icon: Icon(Icons.change_history, size: 18),
            ),
          ],
          selected: {_isTriangleHeronMode},
          onSelectionChanged: (selection) {
            _changeTriangleMode(selection.first);
          },
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  // =========================================================
  // Change Triangle Mode
  // =========================================================

  void _changeTriangleMode(bool heronMode) {
    if (_isTriangleHeronMode == heronMode) {
      return;
    }

    _clearInputs();

    setState(() {
      _isTriangleHeronMode = heronMode;

      _createGroups();
      _addListeners();
    });

    _notifyMeasurementChanged();
  }

  // =========================================================
  // Widget Update
  // =========================================================

  @override
  void didUpdateWidget(covariant MeasurementCardSection oldWidget) {
    super.didUpdateWidget(oldWidget);

    final methodChanged =
        oldWidget.measurementMethod != widget.measurementMethod;

    final shapeChanged = oldWidget.landShape != widget.landShape;

    if (!methodChanged && !shapeChanged) {
      return;
    }

    _clearInputs();

    if (shapeChanged) {
      if (widget.landShape == LandShape.rectangle) {
        _isDetailedRectangleMode = false;
      } else {
        _isDetailedRectangleMode = false;
      }

      if (widget.landShape != LandShape.triangle) {
        _isTriangleHeronMode = false;
      }

      _polygonTriangleCount = 1;
    }

    _createGroups();
    _addListeners();

    _notifyMeasurementChangedPostFrame();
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

  void _addInputListeners(MeasurementInput input) {
    input.primaryController.addListener(_notifyMeasurementChanged);

    input.secondaryController.addListener(_notifyMeasurementChanged);

    input.inchController.addListener(_notifyMeasurementChanged);
  }

  void _removeInputListeners(MeasurementInput input) {
    input.primaryController.removeListener(_notifyMeasurementChanged);

    input.secondaryController.removeListener(_notifyMeasurementChanged);

    input.inchController.removeListener(_notifyMeasurementChanged);
  }

  // =========================================================
  // Notify Parent
  // =========================================================

  void _notifyMeasurementChanged() {
    if (!mounted) {
      return;
    }

    widget.onMeasurementChanged(measurement);
  }

  // =========================================================
  // Post Frame Notify
  // =========================================================

  void _notifyMeasurementChangedPostFrame() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      widget.onMeasurementChanged(measurement);
    });
  }

  // =========================================================
  // Public Notify
  // =========================================================

  void notifyMeasurementChanged() {
    _notifyMeasurementChanged();
  }

  // =========================================================
  // Reset
  // =========================================================

  void resetInputs() {
    _clearInputs();

    setState(() {
      _isDetailedRectangleMode = false;
      _isTriangleHeronMode = false;
      _polygonTriangleCount = 1;

      _createGroups();
      _addListeners();
    });

    _notifyMeasurementChangedPostFrame();
  }

  // =========================================================
  // Clear Inputs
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
  }

  // =========================================================
  // Add Input
  // =========================================================

  void _addGroupInput(MeasurementInputGroup group) {
    final input = MeasurementInput();

    _addInputListeners(input);

    setState(() {
      group.inputs.add(input);
    });

    _notifyMeasurementChanged();
  }

  // =========================================================
  // Remove Input
  // =========================================================

  void _removeGroupInput(MeasurementInputGroup group, int index) {
    if (group.inputs.length <= 1) {
      return;
    }

    final input = group.inputs.removeAt(index);

    _removeInputListeners(input);
    input.dispose();

    setState(() {});

    _notifyMeasurementChanged();
  }

  // =========================================================
  // Build Group
  // =========================================================

  Widget _buildGroup(MeasurementInputGroup group) {
    final method = widget.measurementMethod;

    return CalculatorInputFieldCard(
      lengthTitle:
          '${group.title} (${method == MeasurementMethod.guniya ? 'লিংক' : method.shortLabel})'
              .localized,
      items: List.generate(group.inputs.length, (index) {
        final isLast = index == group.inputs.length - 1;

        return Padding(
          padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
          child: MeasurementInputFieldWithButton(
            measurementMethod: method,
            input: group.inputs[index],
            isAddButton: isLast,
            onPressed: () {
              if (isLast) {
                _addGroupInput(group);
              } else {
                _removeGroupInput(group, index);
              }
            },
          ),
        );
      }),
    );
  }

  // =========================================================
  // Build
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Rectangle selector
        _buildRectangleModeSelector(),

        if (widget.landShape == LandShape.rectangle) const SizedBox(height: 16),

        // Triangle selector
        _buildTriangleModeSelector(),

        if (widget.landShape == LandShape.polygon) ...[
          const PolygonHelpCard(),
          const SizedBox(height: 16),
        ],

        for (int i = 0; i < inputGroups.length; i++) ...[
          _buildGroup(inputGroups[i]),
          if (i < inputGroups.length - 1) const SizedBox(height: 16),
        ],

        if (widget.landShape == LandShape.polygon)
          PolygonTriangleButtons(
            triangleCount: _polygonTriangleCount,
            onAdd: _addPolygonTriangle,
            onRemove: _removePolygonTriangle,
          ),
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
