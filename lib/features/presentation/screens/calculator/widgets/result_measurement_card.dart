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
  final List<MeasurementInput> inputs;
  final MeasurementMethod measurementMethod;

  double _getValue(MeasurementInput input) {
    return double.tryParse(
      input.value.trim(),
    ) ??
        0;
  }

  @override
  Widget build(BuildContext context) {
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
              inputs.length,
                  (index) {
                final value = _getValue(
                  inputs[index],
                );

                final converted =
                MeasurementFormatter
                    .inputToFeetAndInch(
                  value: value,
                  method: measurementMethod,
                );

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${index + 1}. '
                              '${MeasurementFormatter.formatNumber(value)} '
                              '${measurementMethod.shortLabel}',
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
                        converted,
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
}