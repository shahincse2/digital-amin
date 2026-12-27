import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';

import '../models/work_step.dart';
import 'work_sheet.dart';

/// খাতার জায়গা। [makeSteps] `null` হলে (সংখ্যা দেওয়া হয়নি) ইঙ্গিত দেখায়;
/// হিসাব করতে গিয়ে ভুল ধরা পড়লে (যেমন অসম্ভব ত্রিভুজ) লাল বার্তা; নইলে খাতা।
class GuideOutput extends StatelessWidget {
  const GuideOutput({super.key, required this.makeSteps});

  final List<WorkStep> Function()? makeSteps;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final maker = makeSteps;
    if (maker == null) return _hint(l10n.guideEnterNumbers);

    try {
      final steps = maker();
      return steps.isEmpty
          ? _hint(l10n.guideEnterNumbers)
          : WorkSheet(steps: steps);
    } on FormatException catch (error) {
      return _error(error.message);
    } on ArgumentError {
      return _error(l10n.converterErrorFailed);
    }
  }

  Widget _hint(String text) => Text(text, style: const TextStyle(fontSize: 16));

  Widget _error(String text) => Text(
    text,
    style: const TextStyle(color: AppColors.errorTextColor, fontSize: 15),
  );
}
