import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../app/app_colors.dart';
import '../../../../../shared/widgets/app_bar_widget.dart';
import '../../../../../shared/widgets/category_title.dart';
import '../../../../../shared/widgets/models/notification_item.dart';
import '../../../../../shared/widgets/notification_mode.dart';

import '../../history/domain/entities/measurement_history.dart';
import '../../history/presentation/providers/measurement_history_provider.dart';

import '../../plot/presentation/screens/add_plot_screen.dart';
import '../../plot/presentation/screens/new_plot_screen.dart';
import '../models/calculation_result.dart';
import '../models/measurement_input.dart';
import '../models/measurement_method.dart';
import '../services/land_calculation_service.dart';
import '../widgets/calculate_and_reset_button.dart';
import '../widgets/calculation_result_bottom_sheet.dart';
import '../widgets/measurement_card_section.dart';

import '../../plot/models/plot_draft.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key, this.initialPlotDraft, this.plotContext});

  final PlotDraft? initialPlotDraft;
  final PlotCalculationContext? plotContext;

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  MeasurementMethod selectedMethod = MeasurementMethod.feet;

  final GlobalKey<MeasurementCardSectionState> _measurementCardKey =
      GlobalKey<MeasurementCardSectionState>();

  List<MeasurementInput> lengthInputs = [];

  List<MeasurementInput> widthInputs = [];

  CalculationResult? calculationResult;

  static const LandCalculationService _calculationService =
      LandCalculationService();

  // =========================================
  // Inputs
  // =========================================

  void _onInputsChanged(
    List<MeasurementInput> length,
    List<MeasurementInput> width,
  ) {
    lengthInputs = length;
    widthInputs = width;
  }

  // =========================================
  // Method
  // =========================================

  void _selectMethod(MeasurementMethod method) {
    if (selectedMethod == method) {
      return;
    }

    setState(() {
      selectedMethod = method;
      calculationResult = null;
    });
  }

  // =========================================
  // Calculate
  // =========================================

  Future<void> _calculate() async {
    FocusScope.of(context).unfocus();

    if (lengthInputs.isEmpty || widthInputs.isEmpty) {
      _showMessage('দৈর্ঘ্য এবং প্রস্থের মাপ দিন।');
      return;
    }

    try {
      final result = _calculationService.calculate(
        method: selectedMethod,
        lengthInputs: lengthInputs,
        widthInputs: widthInputs,
      );

      setState(() {
        calculationResult = result;
      });

      // =====================================
      // ONLY RECENT HISTORY
      // =====================================

      final history = MeasurementHistory(
        id: DateTime
            .now()
            .microsecondsSinceEpoch
            .toString(),
        method: selectedMethod,
        createdAt: DateTime.now(),
        shotok: result.shotok,
        isFavorite: false,
        lengthInputs: List<MeasurementInput>.from(lengthInputs),
        widthInputs: List<MeasurementInput>.from(widthInputs),
      );

      await context.read<MeasurementHistoryProvider>().addHistory(history);

      if (!mounted) {
        return;
      }

      // =====================================
      // Result
      // =====================================

      await showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        builder: (_) {
          return CalculationResultBottomSheet(
            result: result,
            measurementMethod: selectedMethod,
            lengthInputs: lengthInputs,
            widthInputs: widthInputs,

            // IMPORTANT
            onSave: () {
              Navigator.pop(context);
              _saveToPlot();
            },
          );
        },
      );
    } on FormatException catch (error) {
      _showMessage(error.message);
    } on ArgumentError catch (error) {
      _showMessage(error.message ?? 'ইনপুট সঠিক নয়।');
    } catch (error, stackTrace) {
      debugPrint('CALCULATION ERROR: $error');
      debugPrintStack(stackTrace: stackTrace);

      _showMessage(
        'হিসাব করার সময় সমস্যা হয়েছে: $error',
      );
    }
  }

  // =========================================
  // Save
  // =========================================

  Future<void> _saveToPlot() async {
    if (calculationResult == null) {
      return;
    }

    final updatedDraft = (widget.initialPlotDraft ?? const PlotDraft())
        .copyWith(
      measurementMethod: selectedMethod,
      lengthInputs: List<MeasurementInput>.from(lengthInputs),
      widthInputs: List<MeasurementInput>.from(widthInputs),
      calculationResult: calculationResult,
      historyId: DateTime
          .now()
          .microsecondsSinceEpoch
          .toString(),
    );

    // =====================================
    // Flow 2:
    // New Plot → Calculator → Save
    // =====================================

    if (widget.initialPlotDraft != null) {
      Navigator.pop(context, updatedDraft);
      return;
    }

    // =====================================
    // Flow 3:
    // Calculator → Save → New Plot
    // =====================================

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NewPlotScreen(initialDraft: updatedDraft),
      ),
    );
  }

  // =========================================
  // Reset
  // =========================================

  void _reset() {
    _measurementCardKey.currentState?.resetInputs();

    setState(() {
      calculationResult = null;
    });
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  // =========================================
  // Build
  // =========================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            AppBarWidget(
              leading: Icons.arrow_back_ios_new_outlined,
              onPressed: () {
                Navigator.pop(context);
              },
              title: 'Calculator Screen',
            ),

            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  const CategoryTitle(title: 'পরিমাপের মাধ্যম'),

                  const SizedBox(height: 8),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: MeasurementMethod.values.map((method) {
                        final selected = selectedMethod == method;

                        return Padding(
                          padding: const EdgeInsets.only(right: 4),
                          child: ChoiceChip(
                            selected: selected,
                            selectedColor: AppColors.primaryColor,
                            checkmarkColor: Colors.white,
                            labelStyle: TextStyle(
                              color: selected
                                  ? Colors.white
                                  : AppColors.blackColor,
                            ),
                            label: Text(method.label),
                            onSelected: (value) {
                              if (value) {
                                _selectMethod(method);
                              }
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  const SizedBox(height: 16),

                  NotificationCard(
                    notification: NotificationItem(
                      icon: Icons.cloud,
                      mode: 'Online Mode',
                      title: 'You are online.',
                      isOnline: true,
                    ),
                    isOnline: true,
                  ),

                  const SizedBox(height: 16),

                  MeasurementCardSection(
                    key: _measurementCardKey,
                    measurementMethod: selectedMethod,
                    onInputsChanged: _onInputsChanged,
                  ),

                  const SizedBox(height: 16),

                  ActionButtonsRow(
                    child: 'হিসাব করুন',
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
