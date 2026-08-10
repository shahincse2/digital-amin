import 'package:flutter/material.dart';

import '../../../../../app/app_colors.dart';
import '../models/measurement_input.dart';
import '../models/measurement_method.dart';
import '../utils/measurement_formatter.dart';

class ResultMeasurementCard extends StatelessWidget {
  const ResultMeasurementCard({
    super.key,
    required this.title,
    required this.inputs,
    required this.measurementMethod,
  });

  final String title;
  final List inputs;
  final MeasurementMethod measurementMethod;

  @override
  Widget build(BuildContext context) {
    final validInputs = inputs
        .where((input) => !input.isEmpty)
        .toList();

    return Card(
      elevation: 1,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: AppColors.cardColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: AppColors.blackColor,
              ),
            ),

            const Divider(height: 12),

            ...List.generate(
              validInputs.length,
                  (index) {
                final input = validInputs[index];

                final feet = input.toFeet(
                  measurementMethod,
                );

                // =====================================
                // Guniya
                // =====================================

                if (measurementMethod ==
                    MeasurementMethod.guniya) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${index + 1}. '
                                '${input.primaryValue} লিঙ্ক',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: AppColors.blackColor,
                            ),
                          ),
                        ),

                        const SizedBox(width: 8),

                        const Icon(
                          Icons.arrow_forward,
                          size: 17,
                          color: Colors.black45,
                        ),

                        const SizedBox(width: 8),

                        Text(
                          MeasurementFormatter.feetAndInch(
                            feet,
                          ),
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                // =====================================
                // Feet / Nol
                // =====================================

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${index + 1}. '
                              '${_inputText(input)}',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.blackColor,
                          ),
                        ),
                      ),

                      const SizedBox(width: 8),

                      const Icon(
                        Icons.arrow_forward,
                        size: 17,
                        color: Colors.black45,
                      ),

                      const SizedBox(width: 8),

                      Text(
                        MeasurementFormatter.feetAndInch(
                          feet,
                        ),
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // =========================================
  // Input Text
  // =========================================

  String _inputText(
      MeasurementInput input,
      ) {
    switch (measurementMethod) {
      case MeasurementMethod.feet:
        return '${input.primaryValue} ফুট '
            '${input.secondaryValue} ইঞ্চি';

      case MeasurementMethod.guniya:
        return '${input.primaryValue} লিঙ্ক';

      case MeasurementMethod.nol:
        return '${input.primaryValue} নল '
            '${input.secondaryValue} হাত '
            '${input.inchValue} ইঞ্চি';
    }
  }
}