import '../../domain/entities/plot.dart';
import '../../models/plot_draft.dart';
import '../controllers/new_plot_form_controller.dart';
import '../providers/plot_provider.dart';

class NewPlotSaveController {
  NewPlotSaveController({
    required this.formController,
    required this.editingPlot,
  });

  final NewPlotFormController formController;
  final Plot? editingPlot;

  // =========================================================
  // Validation
  // =========================================================

  String? validate({
    required String? division,
    required String? district,
    required String? upazila,
    required String? union,
    required String? mouza,
  }) {
    if (_empty(division)) {
      return 'বিভাগ নির্বাচন করুন।';
    }

    if (_empty(district)) {
      return 'জেলা নির্বাচন করুন।';
    }

    if (_empty(upazila)) {
      return 'উপজেলা নির্বাচন করুন।';
    }

    if (_empty(union)) {
      return 'ইউনিয়ন নির্বাচন করুন।';
    }

    if (_empty(mouza)) {
      return 'মৌজা / গ্রাম নির্বাচন করুন।';
    }

    if (formController.jlController.text.trim().isEmpty) {
      return 'জে এল নাম্বার দিতে হবে।';
    }

    if (formController.dagController.text.trim().isEmpty) {
      return 'দাগ নম্বর অবশ্যই দিতে হবে।';
    }

    if (formController.draft?.calculationResult == null) {
      return 'প্রথমে ক্যালকুলেটর দিয়ে জমির পরিমাপ করুন।';
    }

    if (formController.draft?.measurementMethod == null) {
      return 'পরিমাপের মাধ্যম পাওয়া যায়নি।';
    }

    return null;
  }

  bool _empty(String? value) {
    return value == null || value.trim().isEmpty;
  }

  // =========================================================
  // Build Plot
  // =========================================================

  Plot buildPlot({
    required String? division,
    required String? district,
    required String? upazila,
    required String? union,
    required String? mouza,
  }) {
    final PlotDraft draft = formController.buildDraft(
      division: division,
      district: district,
      upazila: upazila,
      union: union,
      mouza: mouza,
    );

    final calculationResult = draft.calculationResult;
    final measurementMethod = draft.measurementMethod;

    if (calculationResult == null) {
      throw StateError('Calculation result is required to build Plot.');
    }

    if (measurementMethod == null) {
      throw StateError('Measurement method is required to build Plot.');
    }

    return Plot(
      id: editingPlot?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      division: draft.division ?? '',
      district: draft.district ?? '',
      upazila: draft.upazila ?? '',
      union: draft.union ?? '',
      mouza: draft.mouza ?? '',
      jlNumber: draft.jlNumber ?? '',
      dagNumber: draft.dagNumber ?? '',
      khatianNumber: draft.khatianNumber,
      ownerName: draft.ownerName,
      shotok: calculationResult.shotok,
      measurementMethod: measurementMethod,
      createdAt: editingPlot?.createdAt ?? DateTime.now(),
      lengthInputs: draft.lengthInputs,
      widthInputs: draft.widthInputs,
      calculationResult: calculationResult,
    );
  }

  // =========================================================
  // Save
  // =========================================================

  Future<Plot> save({
    required PlotProvider provider,
    required String? division,
    required String? district,
    required String? upazila,
    required String? union,
    required String? mouza,
  }) async {
    final plot = buildPlot(
      division: division,
      district: district,
      upazila: upazila,
      union: union,
      mouza: mouza,
    );

    if (editingPlot != null) {
      await provider.updatePlot(plot);
    } else {
      await provider.addPlot(plot);
    }

    return plot;
  }
}
