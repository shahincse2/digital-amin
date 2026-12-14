import '../../domain/entities/plot.dart';
import '../../models/plot_draft.dart';
import '../models/plot_form_controllers.dart';
import '../providers/new_plot_form_provider.dart';

bool _blank(String? text) => text == null || text.trim().isEmpty;

/// ফর্মের অবস্থা ও লেখা থেকে খসড়া, যাচাই ও প্লট বানানোর খাঁটি (pure) ফাংশন।
abstract final class NewPlotBuilder {
  /// ঠিক না থাকলে ইউজারকে দেখানোর বার্তা; সব ঠিক থাকলে `null`।
  static String? validate(NewPlotFormState state, PlotFormTexts texts) {
    final location = state.location;
    final draft = state.draft;

    if (_blank(location.division)) return 'বিভাগ নির্বাচন করুন।';
    if (_blank(location.district)) return 'জেলা নির্বাচন করুন।';
    if (_blank(location.upazila)) return 'উপজেলা নির্বাচন করুন।';
    if (_blank(location.union)) return 'ইউনিয়ন নির্বাচন করুন।';
    if (_blank(location.mouza)) return 'মৌজা / গ্রামের নাম লিখুন বা বেছে নিন।';
    if (_blank(texts.jl)) return 'জে এল নাম্বার দিতে হবে।';
    if (_blank(texts.dag)) return 'দাগ নম্বর অবশ্যই দিতে হবে।';
    if (draft?.calculationResult == null) {
      return 'প্রথমে ক্যালকুলেটর দিয়ে জমির পরিমাপ করুন।';
    }
    if (draft?.measurementMethod == null) return 'পরিমাপের মাধ্যম পাওয়া যায়নি।';
    return null;
  }

  static PlotDraft draft(NewPlotFormState state, PlotFormTexts texts) {
    final old = state.draft;
    final location = state.location;

    return PlotDraft(
      division: location.division,
      district: location.district,
      upazila: location.upazila,
      union: location.union,
      mouza: location.mouza,
      jlNumber: texts.jl.trim(),
      dagNumber: texts.dag.trim(),
      khatianNumber: texts.khatian.trim(),
      ownerName: texts.owner.trim(),
      measurementMethod: old?.measurementMethod,
      lengthInputs: old?.lengthInputs ?? const [],
      widthInputs: old?.widthInputs ?? const [],
      calculationResult: old?.calculationResult,
      measurementSection: old?.measurementSection,
      historyId: old?.historyId,
    );
  }

  /// [validate] পাস করার পরে ডাকতে হয়। [now] দিয়ে নতুন প্লটের id ও তারিখ হয়।
  static Plot plot(
    NewPlotFormState state,
    PlotFormTexts texts, {
    required DateTime now,
    Plot? editing,
  }) {
    final value = draft(state, texts);
    final result = value.calculationResult;
    final method = value.measurementMethod;

    if (result == null || method == null) {
      throw StateError('পরিমাপ ছাড়া প্লট বানানো যায় না।');
    }

    return Plot(
      id: editing?.id ?? now.microsecondsSinceEpoch.toString(),
      division: value.division ?? '',
      district: value.district ?? '',
      upazila: value.upazila ?? '',
      union: value.union ?? '',
      mouza: value.mouza ?? '',
      jlNumber: value.jlNumber ?? '',
      dagNumber: value.dagNumber ?? '',
      khatianNumber: value.khatianNumber,
      ownerName: value.ownerName,
      shotok: result.shotok,
      measurementMethod: method,
      createdAt: editing?.createdAt ?? now,
      lengthInputs: value.lengthInputs,
      widthInputs: value.widthInputs,
      calculationResult: result,
      measurementSection: value.measurementSection,
    );
  }
}
