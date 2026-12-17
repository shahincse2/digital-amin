import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';

import '../models/land_shape.dart';
import '../models/land_shape_measurement.dart';
import '../models/measurement_input.dart';
import '../models/measurement_input_group.dart';
import '../models/measurement_method.dart';
import '../utils/measurement_group_factory.dart';
import 'measurement_group_card.dart';
import 'measurement_mode_selector.dart';
import 'polygon_triangle_controls.dart';

/// একটি অংশের মাপের ইনপুট: আকৃতি অনুযায়ী ঘরগুলো দেখায় এবং প্রতিটি
/// পরিবর্তনে [onMeasurementChanged] ডাকে।
///
/// এই State ইনপুটের controller-গুলোর মালিক; বদলালে বা মুছলে নিজেই dispose করে।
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
  State<MeasurementCardSection> createState() => _MeasurementCardSectionState();
}

class _MeasurementCardSectionState extends State<MeasurementCardSection> {
  late List<MeasurementInputGroup> _groups;

  bool _detailedRectangle = false;
  bool _heronTriangle = false;
  int _polygonTriangles = 1;

  LandShape get _shape => widget.landShape;

  LandShapeMeasurement get _measurement => LandShapeMeasurement(
    shape: _shape,
    groups: List<MeasurementInputGroup>.unmodifiable(_groups),
  );

  @override
  void initState() {
    super.initState();
    _createGroups();
    _notifyPostFrame();
  }

  @override
  void didUpdateWidget(covariant MeasurementCardSection oldWidget) {
    super.didUpdateWidget(oldWidget);

    final shapeChanged = oldWidget.landShape != _shape;
    if (!shapeChanged &&
        oldWidget.measurementMethod == widget.measurementMethod) {
      return;
    }

    _disposeGroups();
    if (shapeChanged) {
      _detailedRectangle = false;
      _heronTriangle = false;
      _polygonTriangles = 1;
    }
    _createGroups();
    _notifyPostFrame();
  }

  @override
  void dispose() {
    _disposeGroups();
    super.dispose();
  }

  // ---------------------------------------------------------------
  // Groups
  // ---------------------------------------------------------------

  void _createGroups() {
    _groups = MeasurementGroupFactory.create(
      _shape,
      detailedRectangle: _detailedRectangle,
      heronTriangle: _heronTriangle,
      polygonTriangles: _polygonTriangles,
    );
    _groups.forEach(_listenToGroup);
  }

  void _disposeGroups() {
    for (final group in _groups) {
      for (final input in group.inputs) {
        _removeListeners(input);
        input.dispose();
      }
    }
  }

  /// মোড বদলালে পুরোনো ইনপুট মুছে নতুন ঘর বানায়।
  void _changeMode(VoidCallback change) {
    _disposeGroups();
    setState(() {
      change();
      _createGroups();
    });
    _notifyPostFrame();
  }

  // ---------------------------------------------------------------
  // Listeners & notify
  // ---------------------------------------------------------------

  void _listenToGroup(MeasurementInputGroup group) =>
      group.inputs.forEach(_addListeners);

  void _addListeners(MeasurementInput input) {
    input.primaryController.addListener(_notify);
    input.secondaryController.addListener(_notify);
    input.inchController.addListener(_notify);
  }

  void _removeListeners(MeasurementInput input) {
    input.primaryController.removeListener(_notify);
    input.secondaryController.removeListener(_notify);
    input.inchController.removeListener(_notify);
  }

  void _notify() {
    if (mounted) widget.onMeasurementChanged(_measurement);
  }

  void _notifyPostFrame() {
    WidgetsBinding.instance.addPostFrameCallback((_) => _notify());
  }

  // ---------------------------------------------------------------
  // Add / remove
  // ---------------------------------------------------------------

  void _addInput(MeasurementInputGroup group) {
    final input = MeasurementInput();
    _addListeners(input);
    setState(() => group.inputs.add(input));
    _notify();
  }

  void _removeInput(MeasurementInputGroup group, int index) {
    if (group.inputs.length <= 1) return;

    final input = group.inputs.removeAt(index);
    _removeListeners(input);
    input.dispose();
    setState(() {});
    _notify();
  }

  void _addPolygonTriangle() {
    _polygonTriangles++;
    final added = MeasurementGroupFactory.polygonTriangle(_polygonTriangles);
    added.forEach(_listenToGroup);
    setState(() => _groups.addAll(added));
    _notify();
  }

  void _removePolygonTriangle() {
    if (_polygonTriangles <= 1) return;

    final removed = _groups.sublist(_groups.length - 3);
    _groups.removeRange(_groups.length - 3, _groups.length);
    for (final group in removed) {
      for (final input in group.inputs) {
        _removeListeners(input);
        input.dispose();
      }
    }
    _polygonTriangles--;
    setState(() {});
    _notify();
  }

  // ---------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (_shape == LandShape.rectangle)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: MeasurementModeSelector(
              firstLabel: context.l10n.modeLengthWidth,
              secondLabel: context.l10n.modeFourSides,
              secondSelected: _detailedRectangle,
              onChanged: (detailed) {
                if (detailed != _detailedRectangle) {
                  _changeMode(() => _detailedRectangle = detailed);
                }
              },
            ),
          ),
        if (_shape == LandShape.triangle)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: MeasurementModeSelector(
              title: context.l10n.modeCalcType,
              firstLabel: context.l10n.modeBaseHeight,
              secondLabel: context.l10n.modeThreeSides,
              secondSelected: _heronTriangle,
              onChanged: (heron) {
                if (heron != _heronTriangle) {
                  _changeMode(() => _heronTriangle = heron);
                }
              },
            ),
          ),
        if (_shape == LandShape.polygon) ...[
          const PolygonHelpCard(),
          const SizedBox(height: 16),
        ],
        for (var i = 0; i < _groups.length; i++) ...[
          MeasurementGroupCard(
            group: _groups[i],
            method: widget.measurementMethod,
            onAdd: () => _addInput(_groups[i]),
            onRemove: (index) => _removeInput(_groups[i], index),
          ),
          if (i < _groups.length - 1) const SizedBox(height: 16),
        ],
        if (_shape == LandShape.polygon)
          PolygonTriangleButtons(
            triangleCount: _polygonTriangles,
            onAdd: _addPolygonTriangle,
            onRemove: _removePolygonTriangle,
          ),
      ],
    );
  }
}
