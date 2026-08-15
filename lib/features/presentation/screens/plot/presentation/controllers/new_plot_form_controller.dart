import 'package:flutter/material.dart';

import '../../domain/entities/plot.dart';
import '../../models/plot_draft.dart';

class NewPlotFormController {
  NewPlotFormController({PlotDraft? initialDraft, Plot? editingPlot}) {
    _initialize(initialDraft: initialDraft, editingPlot: editingPlot);
  }

  // =========================================================
  // Controllers
  // =========================================================

  late final TextEditingController jlController;
  late final TextEditingController dagController;
  late final TextEditingController khatianController;
  late final TextEditingController ownerController;

  // =========================================================
  // Draft
  // =========================================================

  PlotDraft? draft;

  // =========================================================
  // Initialize
  // =========================================================

  void _initialize({PlotDraft? initialDraft, Plot? editingPlot}) {
    if (editingPlot != null) {
      _initializeFromPlot(editingPlot);
      return;
    }

    _initializeFromDraft(initialDraft);
  }

  // =========================================================
  // Existing Plot
  // =========================================================

  void _initializeFromPlot(Plot plot) {
    jlController = TextEditingController(text: plot.jlNumber);

    dagController = TextEditingController(text: plot.dagNumber);

    khatianController = TextEditingController(text: plot.khatianNumber ?? '');

    ownerController = TextEditingController(text: plot.ownerName ?? '');

    draft = PlotDraft(
      division: plot.division,
      district: plot.district,
      upazila: plot.upazila,
      union: plot.union,
      mouza: plot.mouza,
      jlNumber: plot.jlNumber,
      dagNumber: plot.dagNumber,
      khatianNumber: plot.khatianNumber,
      ownerName: plot.ownerName,
      measurementMethod: plot.measurementMethod,
      lengthInputs: plot.lengthInputs ?? const [],
      widthInputs: plot.widthInputs ?? const [],
      calculationResult: plot.calculationResult,
    );
  }

  // =========================================================
  // Draft
  // =========================================================

  void _initializeFromDraft(PlotDraft? value) {
    draft = value;

    jlController = TextEditingController(text: value?.jlNumber ?? '');

    dagController = TextEditingController(text: value?.dagNumber ?? '');

    khatianController = TextEditingController(text: value?.khatianNumber ?? '');

    ownerController = TextEditingController(text: value?.ownerName ?? '');
  }

  // =========================================================
  // Update Draft
  // =========================================================

  void updateDraft(PlotDraft value) {
    draft = value;

    jlController.text = value.jlNumber ?? '';
    dagController.text = value.dagNumber ?? '';
    khatianController.text = value.khatianNumber ?? '';
    ownerController.text = value.ownerName ?? '';
  }

  // =========================================================
  // Build Draft
  // =========================================================

  PlotDraft buildDraft({
    String? division,
    String? district,
    String? upazila,
    String? union,
    String? mouza,
  }) {
    return PlotDraft(
      division: division,
      district: district,
      upazila: upazila,
      union: union,
      mouza: mouza,
      jlNumber: jlController.text.trim(),
      dagNumber: dagController.text.trim(),
      khatianNumber: khatianController.text.trim(),
      ownerName: ownerController.text.trim(),
      measurementMethod: draft?.measurementMethod,
      lengthInputs: draft?.lengthInputs ?? const [],
      widthInputs: draft?.widthInputs ?? const [],
      calculationResult: draft?.calculationResult,
      historyId: draft?.historyId,
    );
  }

  // =========================================================
  // Dispose
  // =========================================================

  void dispose() {
    jlController.dispose();
    dagController.dispose();
    khatianController.dispose();
    ownerController.dispose();
  }
}
