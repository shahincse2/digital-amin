import 'package:flutter/material.dart';

import '../../../../../app/app_colors.dart';
import '../../../../../shared/widgets/app_bar_widget.dart';
import '../../../../../shared/widgets/category_title.dart';
import '../../../../../shared/widgets/models/notification_item.dart';
import '../../../../../shared/widgets/notification_mode.dart';
import '../models/measurement_method.dart';
import '../widgets/calculate_and_reset_button.dart';
import '../widgets/measurement_card_section.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  MeasurementMethod selectedMethod = MeasurementMethod.feet;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          AppBarWidget(
            title: 'Calculator Screen',
          ),

          const SizedBox(height: 16),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                CategoryTitle(
                  title: 'পরিমাপের মাধ্যম',
                ),

                const SizedBox(height: 8),

                // =========================
                // Measurement Methods
                // =========================
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: MeasurementMethod.values.map(
                          (method) {
                        final isSelected =
                            selectedMethod == method;

                        return Padding(
                          padding:
                          const EdgeInsets.only(right: 4),
                          child: ChoiceChip(
                            selected: isSelected,
                            selectedColor:
                            AppColors.primaryColor,
                            checkmarkColor:
                            Colors.white60,
                            labelStyle: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.blackColor,
                            ),
                            label: Text(
                              method.label,
                            ),
                            onSelected: (value) {
                              if (!value) return;

                              setState(() {
                                selectedMethod = method;
                              });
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
                  notification: NotificationItem(
                    icon: Icons.cloud,
                    mode: 'Online Mode',
                    title:
                    'You are online. You are online. You are online.',
                    isOnline: true,
                  ),
                  isOnline: true,
                ),

                const SizedBox(height: 16),

                // =========================
                // Measurement Cards
                // =========================
                MeasurementCardSection(
                  measurementMethod: selectedMethod,
                ),

                const SizedBox(height: 16),

                // =========================
                // Action Buttons
                // =========================
                ActionButtonsRow(
                  child: 'হিসাব করুন',
                  onCalculate: () {},
                  onReset: () {
                    setState(() {
                      selectedMethod =
                          MeasurementMethod.feet;
                    });
                  },
                  icon: Icons.refresh,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}