import 'package:flutter/material.dart';

import '../../domain/entities/plot.dart';
import '../../models/plot_draft.dart';
import '../providers/plot_provider.dart';
import 'new_plot_location_controller.dart';

class NewPlotController extends ChangeNotifier {
  NewPlotController({this.initialDraft, this.editingPlot}) {
    _initialize();
  }

  final PlotDraft? initialDraft;
  final Plot? editingPlot;

  // =========================================================
  // Location
  // =========================================================

  late final NewPlotLocationController location;

  // =========================================================
  // Text Controllers
  // =========================================================

  late final TextEditingController jlController;
  late final TextEditingController dagController;
  late final TextEditingController khatianController;
  late final TextEditingController ownerController;

  // =========================================================
  // Draft
  // =========================================================

  PlotDraft? draft;

  bool get isEditing => editingPlot != null;

  // =========================================================
  // Backward-compatible Location Getters
  // =========================================================

  String? get division => location.division;

  String? get district => location.district;

  String? get upazila => location.upazila;

  String? get union => location.union;

  String? get mouza => location.mouza;

  String? get divisionId => location.divisionId;

  String? get districtId => location.districtId;

  String? get upazilaId => location.upazilaId;

  String? get unionId => location.unionId;

  bool get isLocationLoading => location.isLoading;

  String? get locationError => location.error;

  // =========================================================
  // Initialize
  // =========================================================

  void _initialize() {
    location = NewPlotLocationController();

    if (editingPlot != null) {
      _initializeFromPlot(editingPlot!);
    } else {
      _initializeFromDraft(initialDraft);
    }

    location.addListener(_onLocationChanged);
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
  // Load Location
  // =========================================================

  Future<void> loadLocationData() async {
    await location.load();

    if (location.error != null) {
      return;
    }

    location.restore(
      divisionName: draft?.division,
      districtName: draft?.district,
      upazilaName: draft?.upazila,
      unionName: draft?.union,
      mouzaName: draft?.mouza,
    );
  }

  // =========================================================
  // Location Callbacks
  // =========================================================

  void onDivisionChanged(String? value) {
    location.onDivisionChanged(value);
  }

  void onDistrictChanged(String? value) {
    location.onDistrictChanged(value);
  }

  void onUpazilaChanged(String? value) {
    location.onUpazilaChanged(value);
  }

  void onUnionChanged(String? value) {
    location.onUnionChanged(value);
  }

  void onMouzaChanged(String? value) {
    location.onMouzaChanged(value);
  }

  // =========================================================
  // Location Listener
  // =========================================================

  void _onLocationChanged() {
    notifyListeners();
  }

  // =========================================================
  // Build Draft
  // =========================================================

  PlotDraft buildDraft() {
    return PlotDraft(
      division: location.division,
      district: location.district,
      upazila: location.upazila,
      union: location.union,
      mouza: location.mouza,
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
  // Update Draft
  // =========================================================

  void updateDraft(PlotDraft value) {
    draft = value;

    jlController.text = value.jlNumber ?? '';
    dagController.text = value.dagNumber ?? '';
    khatianController.text = value.khatianNumber ?? '';
    ownerController.text = value.ownerName ?? '';

    // গুরুত্বপূর্ণ:
    // Calculator থেকে Draft ফেরত আসার পর location-এর
    // নামগুলো আবার ID-তে resolve হবে।
    location.restore(
      divisionName: value.division,
      districtName: value.district,
      upazilaName: value.upazila,
      unionName: value.union,
      mouzaName: value.mouza,
    );

    notifyListeners();
  }

  // =========================================================
  // Validation
  // =========================================================

  String? validate() {
    if (location.division == null || location.division!.trim().isEmpty) {
      return 'বিভাগ নির্বাচন করুন।';
    }

    if (location.district == null || location.district!.trim().isEmpty) {
      return 'জেলা নির্বাচন করুন।';
    }

    if (location.upazila == null || location.upazila!.trim().isEmpty) {
      return 'উপজেলা নির্বাচন করুন।';
    }

    if (location.union == null || location.union!.trim().isEmpty) {
      return 'ইউনিয়ন নির্বাচন করুন।';
    }

    if (location.mouza == null || location.mouza!.trim().isEmpty) {
      return 'মৌজা / গ্রাম নির্বাচন করুন।';
    }

    if (jlController.text.trim().isEmpty) {
      return 'জে এল নাম্বার দিতে হবে।';
    }

    if (dagController.text.trim().isEmpty) {
      return 'দাগ নম্বর অবশ্যই দিতে হবে।';
    }

    if (draft?.calculationResult == null) {
      return 'প্রথমে ক্যালকুলেটর দিয়ে জমির পরিমাপ করুন।';
    }

    if (draft?.measurementMethod == null) {
      return 'পরিমাপের মাধ্যম পাওয়া যায়নি।';
    }

    return null;
  }

  // =========================================================
  // Build Plot
  // =========================================================

  Plot buildPlot() {
    final plotDraft = buildDraft();

    final calculationResult = plotDraft.calculationResult;
    final measurementMethod = plotDraft.measurementMethod;

    if (calculationResult == null) {
      throw StateError('Calculation result is required.');
    }

    if (measurementMethod == null) {
      throw StateError('Measurement method is required.');
    }

    return Plot(
      id: editingPlot?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),

      division: plotDraft.division ?? '',
      district: plotDraft.district ?? '',
      upazila: plotDraft.upazila ?? '',
      union: plotDraft.union ?? '',
      mouza: plotDraft.mouza ?? '',

      jlNumber: plotDraft.jlNumber ?? '',
      dagNumber: plotDraft.dagNumber ?? '',

      khatianNumber: plotDraft.khatianNumber,
      ownerName: plotDraft.ownerName,

      shotok: calculationResult.shotok,

      measurementMethod: measurementMethod,

      createdAt: editingPlot?.createdAt ?? DateTime.now(),

      lengthInputs: plotDraft.lengthInputs,
      widthInputs: plotDraft.widthInputs,

      calculationResult: calculationResult,
    );
  }

  // =========================================================
  // Save / Update
  // =========================================================

  Future<Plot> savePlot(PlotProvider provider) async {
    final plot = buildPlot();

    if (isEditing) {
      await provider.updatePlot(plot);
    } else {
      await provider.addPlot(plot);
    }

    return plot;
  }

  // =========================================================
  // Dispose
  // =========================================================

  @override
  void dispose() {
    location.removeListener(_onLocationChanged);
    location.dispose();

    jlController.dispose();
    dagController.dispose();
    khatianController.dispose();
    ownerController.dispose();

    super.dispose();
  }
}
