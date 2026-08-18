import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../app/app_colors.dart';
import '../../../../../app/app_scaffold.dart';
import '../../../../../shared/widgets/app_bar_widget.dart';
import '../../../../../shared/widgets/category_title.dart';
import '../../../../../shared/widgets/models/notification_item.dart';
import '../../../../../shared/widgets/notification_mode.dart';

import '../../history/domain/entities/measurement_history.dart';
import '../../history/presentation/providers/measurement_history_provider.dart';

import '../../plot/models/plot_draft.dart';
import '../../plot/presentation/models/plot_calculation_context.dart';
import '../../plot/presentation/screens/new_plot_screen.dart';

import '../models/calculation_result.dart';
import '../models/land_shape.dart';
import '../models/land_shape_measurement.dart';
import '../models/measurement_input.dart';
import '../models/measurement_method.dart';
import '../services/land_calculation_service.dart';
import '../widgets/calculate_and_reset_button.dart';
import '../widgets/calculation_result_bottom_sheet.dart';
import '../widgets/measurement_card_section.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({
    super.key,
    this.initialPlotDraft,
    this.plotContext,
  });

  final PlotDraft? initialPlotDraft;
  final PlotCalculationContext? plotContext;

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  // =========================================
  // Selected Options
  // =========================================

  MeasurementMethod selectedMethod =
      MeasurementMethod.feet;

  LandShape selectedShape =
      LandShape.rectangle;

  // =========================================
  // Measurement
  // =========================================

  final GlobalKey<MeasurementCardSectionState>
  _measurementCardKey =
  GlobalKey<MeasurementCardSectionState>();

  List<MeasurementInput> lengthInputs = [];
  List<MeasurementInput> widthInputs = [];

  LandShapeMeasurement? currentMeasurement;

  CalculationResult? calculationResult;

  // =========================================
  // Calculation Service
  // =========================================

  static const LandCalculationService
  _calculationService =
  LandCalculationService();

  // =========================================
  // Inputs Changed
  // =========================================

  void _onInputsChanged(LandShapeMeasurement measurement,) {
    currentMeasurement = measurement;

    final state =
        _measurementCardKey.currentState;

    if (state != null) {
      lengthInputs = List<MeasurementInput>.from(
        state.lengthInputs,
      );

      widthInputs = List<MeasurementInput>.from(
        state.widthInputs,
      );
    }

    if (mounted) {
      setState(() {});
    }
  }

  // =========================================
  // Measurement Method
  // =========================================

  void _selectMethod(MeasurementMethod method,) {
    if (selectedMethod == method) {
      return;
    }

    setState(() {
      selectedMethod = method;
      calculationResult = null;
    });
  }

  // =========================================
  // Land Shape
  // =========================================

  void _selectShape(LandShape shape,) {
    if (selectedShape == shape) {
      return;
    }

    setState(() {
      selectedShape = shape;
      calculationResult = null;
      currentMeasurement = null;
    });
  }

  // =========================================
  // Shape Icon
  // =========================================

  IconData _shapeIcon(LandShape shape,) {
    switch (shape) {
      case LandShape.rectangle:
        return Icons.rectangle_outlined;

      case LandShape.square:
        return Icons.crop_square;

      case LandShape.triangle:
        return Icons.change_history;

      case LandShape.trapezium:
        return Icons.filter_none;

      case LandShape.circle:
        return Icons.circle_outlined;

      case LandShape.polygon:
        return Icons.hexagon_outlined;
    }
  }

  // =========================================
  // Calculate
  // =========================================

  Future<void> _calculate() async {
    FocusScope.of(context).unfocus();

    final measurementCard =
        _measurementCardKey.currentState;

    if (measurementCard == null) {
      _showMessage(
        'মাপের ইনপুট পাওয়া যায়নি।',
      );
      return;
    }

    final measurement =
        measurementCard.measurement;

    final hasInput =
    measurement.groups.any(
          (group) =>
          group.inputs.any(
                (input) => !input.isEmpty,
          ),
    );

    if (!hasInput) {
      _showMessage(
        'জমির মাপ দিন।',
      );
      return;
    }

    try {
      // =====================================
      // Calculate
      // =====================================

      final result =
      _calculationService.calculate(
        method: selectedMethod,
        shape: selectedShape,
        measurement: measurement,
        lengthInputs:
        measurementCard.lengthInputs,
        widthInputs:
        measurementCard.widthInputs,
      );

      if (!mounted) {
        return;
      }

      setState(() {
        calculationResult = result;
        currentMeasurement = measurement;
      });

      // =====================================
      // Recent History
      // =====================================

      final history =
      MeasurementHistory(
        id: DateTime
            .now()
            .microsecondsSinceEpoch
            .toString(),
        method: selectedMethod,
        createdAt: DateTime.now(),
        shotok: result.shotok,
        isFavorite: false,
        lengthInputs:
        List<MeasurementInput>.from(
          measurementCard.lengthInputs,
        ),
        widthInputs:
        List<MeasurementInput>.from(
          measurementCard.widthInputs,
        ),
      );

      await context
          .read<MeasurementHistoryProvider>()
          .addHistory(history);

      if (!mounted) {
        return;
      }

      // =====================================
      // Result Bottom Sheet
      // =====================================

      await showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.white,
        shape:
        const RoundedRectangleBorder(
          borderRadius:
          BorderRadius.vertical(
            top: Radius.circular(24),
          ),
        ),
        builder: (_) {
          return CalculationResultBottomSheet(
            result: result,
            measurementMethod:
            selectedMethod,
            lengthInputs:
            measurementCard.lengthInputs,
            widthInputs:
            measurementCard.widthInputs,
            onSave: () {
              Navigator.pop(context);
              _saveToPlot();
            },
          );
        },
      );
    } on FormatException catch (
    error) {
      _showMessage(
        error.message,
      );
    } on ArgumentError catch (
    error) {
      _showMessage(
        error.message ??
            'ইনপুট সঠিক নয়।',
      );
    }
    catch
    (
    error
    ,
    stackTrace,
    ) {
    debugPrint(
    'CALCULATION ERROR: $error',
    );

    debugPrintStack(
    stackTrace: stackTrace,
    );

    _showMessage(
    'হিসাব করার সময় সমস্যা হয়েছে: $error',
    );
    }
  }

  // =========================================
  // Save To Plot
  // =========================================

  Future<void> _saveToPlot() async {
    if (calculationResult == null) {
      return;
    }

    final updatedDraft =
    (widget.initialPlotDraft ??
        const PlotDraft())
        .copyWith(
      measurementMethod:
      selectedMethod,
      lengthInputs:
      List<MeasurementInput>.from(
        lengthInputs,
      ),
      widthInputs:
      List<MeasurementInput>.from(
        widthInputs,
      ),
      calculationResult:
      calculationResult,
      historyId: DateTime
          .now()
          .microsecondsSinceEpoch
          .toString(),
    );

    // =====================================
    // New Plot → Calculator → Save
    // =====================================

    if (widget.initialPlotDraft != null) {
      Navigator.pop(
        context,
        updatedDraft,
      );
      return;
    }

    // =====================================
    // Calculator → Save → New Plot
    // =====================================

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            NewPlotScreen(
              initialDraft:
              updatedDraft,
            ),
      ),
    );
  }

  // =========================================
  // Reset
  // =========================================

  void _reset() {
    _measurementCardKey
        .currentState
        ?.resetInputs();

    setState(() {
      calculationResult = null;
      currentMeasurement = null;
    });
  }

  // =========================================
  // Message
  // =========================================

  void _showMessage(String message,) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
        ),
      );
  }

  // =========================================
  // Build
  // =========================================

  @override
  Widget build(BuildContext context,) {
    return AppScaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // =================================
            // App Bar
            // =================================

            AppBarWidget(
              title: 'Calculator Screen',
              centerTitle: true,
            ),

            const SizedBox(
              height: 16,
            ),

            Padding(
              padding:
              const EdgeInsets.all(8),
              child: Column(
                children: [
                  // ===================================
                  // Measurement Method
                  // ===================================

                  const CategoryTitle(
                    title: 'পরিমাপের মাধ্যম',
                  ),

                  const SizedBox(
                    height: 8,
                  ),

                  SingleChildScrollView(
                    scrollDirection:
                    Axis.horizontal,
                    child: Row(
                      children:
                      MeasurementMethod.values
                          .map(
                            (method) {
                          final selected =
                              selectedMethod ==
                                  method;

                          return Padding(
                            padding:
                            const EdgeInsets
                                .only(
                              right: 4,
                            ),
                            child:
                            ChoiceChip(
                              selected:
                              selected,
                              selectedColor:
                              AppColors
                                  .primaryColor,
                              showCheckmark:
                              false,
                              labelStyle:
                              TextStyle(
                                color: selected
                                    ? Colors
                                    .white
                                    : AppColors
                                    .blackColor,
                              ),
                              label: Text(
                                method.label,
                              ),
                              onSelected:
                                  (value) {
                                if (value) {
                                  _selectMethod(
                                    method,
                                  );
                                }
                              },
                            ),
                          );
                        },
                      ).toList(),
                    ),
                  ),

                  const SizedBox(
                    height: 16,
                  ),

                  // ===================================
                  // Land Shape
                  // ===================================

                  const CategoryTitle(
                    title: 'জমির আকৃতি',
                  ),

                  const SizedBox(
                    height: 8,
                  ),

                  SingleChildScrollView(
                    scrollDirection:
                    Axis.horizontal,
                    child: Row(
                      children:
                      LandShape.values
                          .map(
                            (shape) {
                          final selected =
                              selectedShape ==
                                  shape;

                          return Padding(
                            padding:
                            const EdgeInsets
                                .only(
                              right: 4,
                            ),
                            child:
                            ChoiceChip(
                              selected:
                              selected,
                              selectedColor:
                              AppColors
                                  .primaryColor,
                              showCheckmark:
                              false,
                              labelStyle:
                              TextStyle(
                                color: selected
                                    ? Colors
                                    .white
                                    : AppColors
                                    .blackColor,
                              ),
                              label: Row(
                                mainAxisSize:
                                MainAxisSize
                                    .min,
                                children: [
                                  Icon(
                                    _shapeIcon(
                                      shape,
                                    ),
                                    size: 18,
                                    color: selected
                                        ? Colors
                                        .white
                                        : AppColors
                                        .blackColor,
                                  ),
                                  const SizedBox(
                                    width: 6,
                                  ),
                                  Text(
                                    shape.label,
                                  ),
                                ],
                              ),
                              onSelected:
                                  (value) {
                                if (value) {
                                  _selectShape(
                                    shape,
                                  );
                                }
                              },
                            ),
                          );
                        },
                      ).toList(),
                    ),
                  ),

                  const SizedBox(
                    height: 16,
                  ),

                  // ===================================
                  // Online Mode
                  // ===================================

                  NotificationCard(
                    notification:
                    NotificationItem(
                      icon: Icons.cloud,
                      mode: 'Online Mode',
                      title:
                      'You are online.',
                      isOnline: true,
                    ),
                    isOnline: true,
                  ),

                  const SizedBox(
                    height: 16,
                  ),

                  // ===================================
                  // Measurement Inputs
                  // ===================================

                  MeasurementCardSection(
                    key:
                    _measurementCardKey,
                    measurementMethod:
                    selectedMethod,
                    landShape:
                    selectedShape,
                    onInputsChanged:
                    _onInputsChanged,
                  ),

                  const SizedBox(
                    height: 16,
                  ),

                  // ===================================
                  // Actions
                  // ===================================

                  ActionButtonsRow(
                    child:
                    'হিসাব করুন',
                    onCalculate:
                    _calculate,
                    onReset:
                    _reset,
                    icon:
                    Icons.refresh,
                  ),

                  const SizedBox(
                    height: 24,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}