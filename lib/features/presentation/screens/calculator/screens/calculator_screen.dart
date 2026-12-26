import 'package:digital_amin/shared/utils/app_snack_bar.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/settings/settings_provider.dart';
import 'package:digital_amin/core/utils/decimal_text.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'dart:async';

import 'package:digital_amin/app/app_scaffold.dart';
import 'package:digital_amin/features/presentation/screens/calculator/providers/calculator_controller.dart';
import 'package:digital_amin/features/presentation/screens/calculator/services/calculation_mapper.dart';
import 'package:digital_amin/features/presentation/screens/calculator/state/calculation_outcome.dart';
import 'package:digital_amin/features/presentation/screens/calculator/state/calculator_state.dart';
import 'package:digital_amin/features/presentation/screens/calculator/utils/fill_outcome.dart';
import 'package:digital_amin/features/presentation/screens/calculator/widgets/calculate_and_reset_button.dart';
import 'package:digital_amin/features/presentation/screens/calculator/widgets/calculation_result_bottom_sheet.dart';
import 'package:digital_amin/features/presentation/screens/calculator/widgets/calculator_method_selector.dart';
import 'package:digital_amin/features/presentation/screens/calculator/widgets/calculator_part_card.dart';
import 'package:digital_amin/features/presentation/screens/calculator/widgets/fill_issue_banner.dart';
import 'package:digital_amin/features/presentation/screens/calculator/widgets/measurement_mode_selector.dart';
import 'package:digital_amin/features/presentation/screens/calculator/widgets/shape_picker_sheet.dart';
import 'package:digital_amin/features/presentation/screens/calculator/widgets/target_area_card.dart';
import 'package:digital_amin/features/presentation/screens/plot/models/plot_draft.dart';
import 'package:digital_amin/features/presentation/screens/plot/presentation/models/plot_calculation_context.dart';
import 'package:digital_amin/features/presentation/screens/plot/presentation/screens/new_plot_screen.dart';
import 'package:digital_amin/shared/widgets/app_bar_widget.dart';
import 'package:digital_amin/shared/widgets/category_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digital_amin/app/app_colors.dart';

import '../../history/presentation/providers/history_providers.dart';

class CalculatorScreen extends ConsumerStatefulWidget {
  const CalculatorScreen({super.key, this.initialPlotDraft, this.plotContext});

  final PlotDraft? initialPlotDraft;
  final PlotCalculationContext? plotContext;

  @override
  ConsumerState<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends ConsumerState<CalculatorScreen> {
  final _scope = CalculatorScopeId();
  late final _provider = calculatorControllerProvider(_scope);

  CalculatorController get _controller => ref.read(_provider.notifier);

  Future<void> _addPart() async {
    final shape = await showShapePickerSheet(context);
    if (!mounted || shape == null) return;
    _controller.addPart(shape);
  }

  Future<void> _calculate() async {
    FocusScope.of(context).unfocus();

    switch (_controller.calculate()) {
      case CalculationFailure(:final message):
        _showMessage(message);
      case final CalculationSuccess success:
        await ref.read(historyProvider.notifier).add(success.history);
        if (!mounted) return;
        await _showResult(success);
    }
  }

  Future<void> _showResult(CalculationSuccess success) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.whiteColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => CalculationResultBottomSheet(
        result: success.result,
        measurementMethod: success.method,
        measurements: success.section.parts,
        sectionAreas: success.sectionAreas,
        onSave: () {
          Navigator.pop(sheetContext);
          unawaited(_saveToPlot(success));
        },
      ),
    );
  }

  Future<void> _saveToPlot(CalculationSuccess success) async {
    final draft = buildPlotDraft(
      initial: widget.initialPlotDraft,
      historyId: success.history.id,
      method: success.method,
      result: success.result,
      section: success.section,
    );

    // প্লট থেকে এসে থাকলে খসড়া ফেরত যায়; নইলে নতুন প্লটের পাতা খোলে।
    if (widget.initialPlotDraft != null) {
      Navigator.pop(context, draft);
      return;
    }

    await Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => NewPlotScreen(initialDraft: draft),
      ),
    );
  }

  void _reset() {
    FocusScope.of(context).unfocus();
    _controller.reset();
  }

  /// "মোট জমি" মেলে না হলে কারণের লেখা; ঠিক থাকলে `null`।
  String? _fillIssueText(CalculatorState state) {
    final l10n = context.l10n;
    final outcome = state.fillOutcome;
    switch (outcome.status) {
      case FillStatus.noFit:
        return l10n.calcFillNoFit;
      case FillStatus.tooLarge:
        final units = ref.read(landUnitSystemProvider);
        final perUnit = state.targetUnit.squareFeetPerUnit(units);
        // নিচের দিকে ৩ দশমিক পর্যন্ত, যাতে সর্বোচ্চ মান লক্ষ্যের চেয়ে বেশি দেখায় না।
        final max =
            ((outcome.limitSquareFeet ?? 0) / perUnit * 1000).floor() / 1000;
        final targetFeet = outcome.targetSquareFeet ?? 0;
        return l10n.calcFillTooLarge(
          DecimalText.trimmed(max).localized,
          state.targetUnit.label,
          DecimalText.trimmed(targetFeet / perUnit).localized,
          DecimalText.trimmed(
            ((outcome.limitSquareFeet ?? 0) - targetFeet).abs(),
          ).localized,
        );
      case FillStatus.skewed:
        final units = ref.read(landUnitSystemProvider);
        final perUnit = state.targetUnit.squareFeetPerUnit(units);
        final maxFeet = outcome.limitSquareFeet ?? 0;
        final targetFeet = outcome.targetSquareFeet ?? 0;
        return l10n.calcFillSkewed(
          DecimalText.trimmed(maxFeet / perUnit).localized,
          state.targetUnit.label,
          DecimalText.trimmed(targetFeet / perUnit).localized,
          DecimalText.trimmed(maxFeet - targetFeet).localized,
        );
      case FillStatus.tooSmall:
        final units = ref.read(landUnitSystemProvider);
        final perUnit = state.targetUnit.squareFeetPerUnit(units);
        // উপরের দিকে ৩ দশমিক পর্যন্ত, যাতে সর্বনিম্ন মান লক্ষ্যের চেয়ে কম দেখায় না।
        final min =
            ((outcome.limitSquareFeet ?? 0) / perUnit * 1000).ceil() / 1000;
        return l10n.calcFillTooSmall(
          DecimalText.trimmed(min).localized,
          state.targetUnit.label,
        );
      case FillStatus.idle:
      case FillStatus.filled:
        return null;
    }
  }

  void _showMessage(String message) {
    AppSnackBar.show(context, message);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(_provider);

    return AppScaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            AppBarWidget(title: context.l10n.calcTitle, centerTitle: true),
            const SizedBox(height: 16),
            Padding(
              // দুই পাশে কম ফাঁক, যাতে ভেতরের ঘরগুলো বেশি জায়গা পায়।
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              child: Column(
                children: [
                  Center(
                    child: MeasurementModeSelector(
                      centered: true,
                      firstLabel: context.l10n.calcModeNormal,
                      secondLabel: context.l10n.calcModeFill,
                      secondSelected: state.fillMode,
                      onChanged: (fill) =>
                          _controller.setFillMode(enabled: fill),
                    ),
                  ),
                  if (state.fillMode) ...[
                    TargetAreaCard(
                      unit: state.targetUnit,
                      onUnitSelected: _controller.selectTargetUnit,
                      onChanged: _controller.setTargetText,
                    ),
                    const SizedBox(height: 16),
                  ],
                  CategoryTitle(title: context.l10n.calcMethodTitle),
                  const SizedBox(height: 8),
                  CalculatorMethodSelector(
                    selected: state.method,
                    onSelected: _controller.selectMethod,
                  ),
                  const SizedBox(height: 16),
                  for (var i = 0; i < state.parts.length; i++) ...[
                    CalculatorPartCard(
                      key: ValueKey(state.parts[i].id),
                      part: state.parts[i],
                      number: i + 1,
                      method: state.method,
                      resetCount: state.resetCount,
                      canRemove: state.parts.length > 1,
                      onShapeSelected: (shape) =>
                          _controller.selectShape(state.parts[i].id, shape),
                      onRemove: () => _controller.removePart(state.parts[i].id),
                      onMeasurementChanged: (measurement) => _controller
                          .updateMeasurement(state.parts[i].id, measurement),
                    ),
                    const SizedBox(height: 14),
                  ],
                  // মেলে না বার্তা "অংশ যোগ করুন" বাটনের ঠিক ওপরে, যাতে নজরে পড়ে।
                  if (_fillIssueText(state) case final issue?) ...[
                    FillIssueBanner(text: issue),
                    const SizedBox(height: 12),
                  ],
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _addPart,
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(54),
                      ),
                      icon: const Icon(Icons.add, size: 26),
                      label: Text(
                        context.l10n.calcAddPart,
                        style: const TextStyle(fontSize: 17),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ActionButtonsRow(
                    child: context.l10n.calcCalculate,
                    onCalculate: _calculate,
                    onReset: _reset,
                    icon: Icons.refresh,
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
