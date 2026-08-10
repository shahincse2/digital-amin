import 'package:flutter/material.dart';

import '../../../../../app/app_colors.dart';
import '../../../../../shared/widgets/app_bar_widget.dart';
import '../../../../../shared/widgets/category_title.dart';
import '../../../../../shared/widgets/models/notification_item.dart';
import '../../../../../shared/widgets/notification_mode.dart';
import '../models/calculation_result.dart';
import '../models/measurement_input.dart';
import '../models/measurement_method.dart';
import '../services/land_calculation_service.dart';
import '../widgets/calculate_and_reset_button.dart';
import '../widgets/calculation_result_bottom_sheet.dart';
import '../widgets/measurement_card_section.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({
    super.key,
  });

  @override
  State<CalculatorScreen> createState() =>
      _CalculatorScreenState();
}

class _CalculatorScreenState
    extends State<CalculatorScreen> {
  // =========================
  // Selected Method
  // =========================

  MeasurementMethod selectedMethod =
      MeasurementMethod.feet;

  // =========================
  // Measurement Card Key
  // =========================

  final GlobalKey<MeasurementCardSectionState>
  _measurementCardKey =
  GlobalKey<MeasurementCardSectionState>();

  // =========================
  // Input References
  // =========================

  List<MeasurementInput> lengthInputs = [];

  List<MeasurementInput> widthInputs = [];

  // =========================
  // Result
  // =========================

  CalculationResult? calculationResult;

  // =========================
  // Calculation Service
  // =========================

  static const LandCalculationService
  _calculationService =
  LandCalculationService();

  // =========================
  // Inputs Changed
  // =========================

  void _onInputsChanged(
      List<MeasurementInput> length,
      List<MeasurementInput> width,
      ) {
    lengthInputs = length;
    widthInputs = width;
  }

  // =========================
  // Select Method
  // =========================

  void _selectMethod(
      MeasurementMethod method,
      ) {
    if (selectedMethod == method) {
      return;
    }

    setState(() {
      selectedMethod = method;
      calculationResult = null;
    });
  }

  // =========================
  // Calculate
  // =========================

  void _calculate() {
    FocusScope.of(context).unfocus();

    if (lengthInputs.isEmpty ||
        widthInputs.isEmpty) {
      _showMessage(
        'দৈর্ঘ্য এবং প্রস্থের মাপ দিন।',
      );
      return;
    }

    try {
      final result =
      _calculationService.calculate(
        method: selectedMethod,
        lengthInputs: lengthInputs,
        widthInputs: widthInputs,
      );

      setState(() {
        calculationResult = result;
      });

      // =========================
      // Show Result Bottom Sheet
      // =========================

      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius:
          BorderRadius.vertical(
            top: Radius.circular(24),
          ),
        ),
        builder: (context) {
          return CalculationResultBottomSheet(
            result: result,
            measurementMethod:
            selectedMethod,
            lengthInputs: lengthInputs,
            widthInputs: widthInputs,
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
    } catch (error) {
      _showMessage(
        'হিসাব করার সময় সমস্যা হয়েছে।',
      );
    }
  }

  // =========================
  // Reset
  // =========================

  void _reset() {
    _measurementCardKey.currentState
        ?.resetInputs();

    setState(() {
      calculationResult = null;
    });
  }

  // =========================
  // SnackBar
  // =========================

  void _showMessage(
      String message,
      ) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
        ),
      );
  }

  // =========================
  // Build
  // =========================

  @override
  Widget build(
      BuildContext context,
      ) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const AppBarWidget(
            title: 'Calculator Screen',
          ),

          const SizedBox(height: 16),

          Padding(
            padding:
            const EdgeInsets.all(8.0),
            child: Column(
              children: [
                const CategoryTitle(
                  title:
                  'পরিমাপের মাধ্যম',
                ),

                const SizedBox(height: 8),

                // =========================
                // Measurement Methods
                // =========================

                SingleChildScrollView(
                  scrollDirection:
                  Axis.horizontal,
                  child: Row(
                    children:
                    MeasurementMethod.values
                        .map(
                          (method) {
                        final isSelected =
                            selectedMethod ==
                                method;

                        return Padding(
                          padding:
                          const EdgeInsets
                              .only(
                            right: 4,
                          ),
                          child: ChoiceChip(
                            selected:
                            isSelected,
                            selectedColor:
                            AppColors
                                .primaryColor,
                            checkmarkColor:
                            Colors.white60,
                            labelStyle:
                            TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : AppColors
                                  .blackColor,
                            ),
                            label: Text(
                              method.label,
                            ),
                            onSelected:
                                (value) {
                              if (!value) {
                                return;
                              }

                              _selectMethod(
                                method,
                              );
                            },
                          ),
                        );
                      },
                    ).toList(),
                  ),
                ),

                const SizedBox(height: 16),

                // =========================
                // Notification
                // =========================

                NotificationCard(
                  notification:
                  NotificationItem(
                    icon: Icons.cloud,
                    mode:
                    'Online Mode',
                    title:
                    'You are online.',
                    isOnline: true,
                  ),
                  isOnline: true,
                ),

                const SizedBox(height: 16),

                // =========================
                // Measurement Cards
                // =========================

                MeasurementCardSection(
                  key: _measurementCardKey,
                  measurementMethod:
                  selectedMethod,
                  onInputsChanged:
                  _onInputsChanged,
                ),

                const SizedBox(height: 16),

                // =========================
                // Action Buttons
                // =========================

                ActionButtonsRow(
                  child: 'হিসাব করুন',
                  onCalculate:
                  _calculate,
                  onReset:
                  _reset,
                  icon: Icons.refresh,
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}