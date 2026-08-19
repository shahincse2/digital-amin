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
import '../models/land_measurement_section.dart';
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
  State<CalculatorScreen> createState() =>
      _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  // =========================================================
  // Method
  // =========================================================

  MeasurementMethod selectedMethod =
      MeasurementMethod.feet;

  // =========================================================
  // Multi Parts
  // =========================================================

  LandMeasurementSection
  measurementSection =
  const LandMeasurementSection(
    parts: [
      LandShapeMeasurement(
        shape: LandShape.rectangle,
        groups: [],
      ),
    ],
  );

  final List<
      GlobalKey<MeasurementCardSectionState>>
  _measurementKeys = [
    GlobalKey<MeasurementCardSectionState>(),
  ];

  CalculationResult? calculationResult;

  List<double> sectionAreas = [];

  static const LandCalculationService
  _calculationService =
  LandCalculationService();

  // =========================================================
  // Method Selection
  // =========================================================

  void _selectMethod(MeasurementMethod method,) {
    if (selectedMethod == method) {
      return;
    }

    setState(() {
      selectedMethod = method;
      calculationResult = null;
      sectionAreas = [];
    });
  }

  // =========================================================
  // Shape Icon
  // =========================================================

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

  // =========================================================
  // Part Shape
  // =========================================================

  void _selectPartShape(int index,
      LandShape shape,) {
    if (measurementSection
        .parts[index]
        .shape ==
        shape) {
      return;
    }

    final updated =
    LandShapeMeasurement(
      shape: shape,
      groups: const [],
    );

    setState(() {
      measurementSection =
          measurementSection.updatePart(
            index,
            updated,
          );

      calculationResult = null;
      sectionAreas = [];
    });
  }

  // =========================================================
// Measurement Changed
// =========================================================

  void _onMeasurementChanged(int index,
      LandShapeMeasurement measurement,) {
    if (index >= measurementSection.partCount) {
      return;
    }

    // এখানে setState() ব্যবহার করা যাবে না।
    // MeasurementCardSection build/update phase-এর সময়
    // callback করলে parent-কে rebuild করতে গেলে
    // "setState() or markNeedsBuild() called during build"
    // error হয়।

    measurementSection = measurementSection.updatePart(
      index,
      measurement,
    );

    calculationResult = null;
    sectionAreas = [];
  }

  // =========================================================
  // Add Another Part
  // =========================================================

  Future<void> _addAnotherPart() async {
    final shape =
    await _showShapePicker();

    if (!mounted || shape == null) {
      return;
    }

    setState(() {
      measurementSection =
          measurementSection.addPart(
            LandShapeMeasurement(
              shape: shape,
              groups: const [],
            ),
          );

      _measurementKeys.add(
        GlobalKey<
            MeasurementCardSectionState>(),
      );

      calculationResult = null;
      sectionAreas = [];
    });
  }

  // =========================================================
  // Shape Picker
  // =========================================================

  Future<LandShape?> _showShapePicker() {
    return showModalBottomSheet<LandShape>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              16,
              12,
              16,
              20,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 42,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius:
                    BorderRadius.circular(20),
                  ),
                ),

                const SizedBox(height: 18),

                const Text(
                  'জমির আকৃতি নির্বাচন করুন',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                SingleChildScrollView(
                  scrollDirection:
                  Axis.horizontal,
                  child: Row(
                    children:
                    LandShape.values.map(
                          (shape) {
                        return Padding(
                          padding:
                          const EdgeInsets.only(
                            right: 6,
                          ),
                          child: ChoiceChip(
                            selected: false,
                            showCheckmark: false,
                            avatar: Icon(
                              _shapeIcon(shape),
                              size: 18,
                            ),
                            label:
                            Text(shape.label),
                            onSelected: (_) {
                              Navigator.pop(
                                context,
                                shape,
                              );
                            },
                          ),
                        );
                      },
                    ).toList(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // =========================================================
  // Remove Part
  // =========================================================

  void _removePart(int index) {
    if (measurementSection.partCount <=
        1) {
      return;
    }

    setState(() {
      measurementSection =
          measurementSection.removePart(
            index,
          );

      _measurementKeys.removeAt(index);

      calculationResult = null;
      sectionAreas = [];
    });
  }

  // =========================================================
  // Calculate
  // =========================================================

  Future<void> _calculate() async {
    FocusScope.of(context).unfocus();

    if (measurementSection.isEmpty) {
      _showMessage(
        'জমির মাপ দিন।',
      );
      return;
    }

    try {
      final areas = <double>[];

      for (int i = 0;
      i < measurementSection.partCount;
      i++) {
        final measurement =
        measurementSection.parts[i];

        if (!measurement.hasInput) {
          if (measurement.shape ==
              LandShape.polygon) {
            throw const FormatException(
              'অনিয়মিত জমির জন্য জমিকে সহজ অংশে '
                  'ভাগ করে অংশ যোগ করুন।',
            );
          }

          throw FormatException(
            'অংশ ${i + 1}-এর '
                '${measurement.shape.label} এর মাপ দিন।',
          );
        }

        final area =
        _calculationService
            .calculateShapeArea(
          measurement: measurement,
          method: selectedMethod,
        );

        areas.add(area);
      }

      final result =
      _calculationService.calculateAll(
        measurements:
        measurementSection.parts,
        method: selectedMethod,
      );

      setState(() {
        calculationResult = result;
        sectionAreas = areas;
      });

      // =====================================================
      // History
      // =====================================================

      final first =
          measurementSection.parts.first;

      final legacyLength =
      first.groups.isNotEmpty
          ? List<MeasurementInput>.from(
        first.groups.first.inputs,
      )
          : <MeasurementInput>[];

      final legacyWidth =
      first.groups.length > 1
          ? List<MeasurementInput>.from(
        first.groups[1].inputs,
      )
          : <MeasurementInput>[];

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
        lengthInputs: legacyLength,
        widthInputs: legacyWidth,
        measurementSection:
        measurementSection,
      );

      await context
          .read<
          MeasurementHistoryProvider>()
          .addHistory(history);

      if (!mounted) {
        return;
      }

      // =====================================================
      // Result
      // =====================================================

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
            measurements:
            measurementSection.parts,
            sectionAreas: areas,
            onSave: () {
              Navigator.pop(context);
              _saveToPlot();
            },
          );
        },
      );
    } on FormatException catch (error) {
      _showMessage(
        error.message,
      );
    } on ArgumentError catch (error) {
      _showMessage(
        error.message ??
            'ইনপুট সঠিক নয়।',
      );
    } catch (error, stackTrace) {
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

  // =========================================================
  // Save To Plot
  // =========================================================

  Future<void> _saveToPlot() async {
    if (calculationResult == null) {
      return;
    }

    final first =
        measurementSection.parts.first;

    final lengthInputs =
    first.groups.isNotEmpty
        ? List<MeasurementInput>.from(
      first.groups.first.inputs,
    )
        : <MeasurementInput>[];

    final widthInputs =
    first.groups.length > 1
        ? List<MeasurementInput>.from(
      first.groups[1].inputs,
    )
        : <MeasurementInput>[];

    final updatedDraft =
    (widget.initialPlotDraft ??
        const PlotDraft())
        .copyWith(
      measurementMethod:
      selectedMethod,
      lengthInputs:
      lengthInputs,
      widthInputs:
      widthInputs,
      calculationResult:
      calculationResult,
      measurementSection:
      measurementSection,
      historyId:
      DateTime
          .now()
          .microsecondsSinceEpoch
          .toString(),
    );

    // =====================================================
    // New Plot → Calculator → Save
    // =====================================================

    if (widget.initialPlotDraft !=
        null) {
      Navigator.pop(
        context,
        updatedDraft,
      );

      return;
    }

    // =====================================================
    // Calculator → Save → New Plot
    // =====================================================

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

  // =========================================================
  // Reset
  // =========================================================

  void _reset() {
    for (final key in _measurementKeys) {
      key.currentState?.resetInputs();
    }

    setState(() {
      measurementSection =
          LandMeasurementSection(
            parts: [
              const LandShapeMeasurement(
                shape: LandShape.rectangle,
                groups: [],
              ),
            ],
          );

      _measurementKeys
        ..clear()
        ..add(
          GlobalKey<
              MeasurementCardSectionState>(),
        );

      calculationResult = null;
      sectionAreas = [];
    });
  }

  // =========================================================
  // Message
  // =========================================================

  void _showMessage(String message,) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
        ),
      );
  }

  // =========================================================
  // Build Part
  // =========================================================

  Widget _buildPart(int index) {
    final part =
    measurementSection.parts[index];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
        BorderRadius.circular(16),
        border: Border.all(
          color: Colors.black12,
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'জমির অংশ ${index + 1}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              if (measurementSection
                  .partCount >
                  1)
                IconButton(
                  onPressed: () {
                    _removePart(index);
                  },
                  tooltip: 'অংশ মুছে দিন',
                  icon: const Icon(
                    Icons.delete_outline,
                    size: 20,
                  ),
                ),
            ],
          ),

          const SizedBox(height: 8),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children:
              LandShape.values.map(
                    (shape) {
                  final selected =
                      part.shape == shape;

                  return Padding(
                    padding:
                    const EdgeInsets.only(
                      right: 5,
                    ),
                    child: ChoiceChip(
                      selected: selected,
                      selectedColor:
                      AppColors.primaryColor,
                      showCheckmark: false,
                      labelStyle:
                      TextStyle(
                        color: selected
                            ? Colors.white
                            : AppColors.blackColor,
                      ),
                      label: Row(
                        mainAxisSize:
                        MainAxisSize.min,
                        children: [
                          Icon(
                            _shapeIcon(shape),
                            size: 17,
                            color: selected
                                ? Colors.white
                                : AppColors.blackColor,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Text(shape.label),
                        ],
                      ),
                      onSelected: (value) {
                        if (value) {
                          _selectPartShape(
                            index,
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

          const SizedBox(height: 14),

          MeasurementCardSection(
            key: _measurementKeys[index],
            measurementMethod:
            selectedMethod,
            landShape:
            part.shape,
            onMeasurementChanged:
                (measurement) {
              _onMeasurementChanged(
                index,
                measurement,
              );
            },
          ),
        ],
      ),
    );
  }

  // =========================================================
  // Build
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            AppBarWidget(
              title: 'Calculator Screen',
              centerTitle: true,
            ),

            const SizedBox(height: 16),

            Padding(
              padding:
              const EdgeInsets.all(8),
              child: Column(
                children: [
                  // =================================================
                  // Measurement Method
                  // =================================================

                  const CategoryTitle(
                    title: 'পরিমাপের মাধ্যম',
                  ),

                  const SizedBox(height: 8),

                  SingleChildScrollView(
                    scrollDirection:
                    Axis.horizontal,
                    child: Row(
                      children:
                      MeasurementMethod.values.map(
                            (method) {
                          final selected =
                              selectedMethod ==
                                  method;

                          return Padding(
                            padding:
                            const EdgeInsets.only(
                              right: 4,
                            ),
                            child: ChoiceChip(
                              selected:
                              selected,
                              selectedColor:
                              AppColors
                                  .primaryColor,
                              showCheckmark: false,
                              labelStyle:
                              TextStyle(
                                color: selected
                                    ? Colors.white
                                    : AppColors
                                    .blackColor,
                              ),
                              label:
                              Text(method.label),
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

                  const SizedBox(height: 16),

                  // =================================================
                  // Online
                  // =================================================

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

                  const SizedBox(height: 16),

                  // =================================================
                  // Parts
                  // =================================================

                  for (int i = 0;
                  i <
                      measurementSection
                          .partCount;
                  i++) ...[
                    _buildPart(i),
                    if (i <
                        measurementSection
                            .partCount -
                            1)
                      const SizedBox(
                        height: 14,
                      ),
                  ],

                  const SizedBox(height: 16),

                  // =================================================
                  // Add Another Part
                  // =================================================

                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed:
                      _addAnotherPart,
                      icon: const Icon(
                        Icons.add,
                      ),
                      label: const Text(
                        'আরেকটি অংশ যোগ করুন',
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // =================================================
                  // Calculate + Reset
                  // =================================================

                  ActionButtonsRow(
                    child: 'হিসাব করুন',
                    onCalculate:
                    _calculate,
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