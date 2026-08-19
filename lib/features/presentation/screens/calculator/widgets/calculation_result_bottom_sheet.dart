import 'package:flutter/material.dart';

import '../../../../../app/app_colors.dart';
import '../models/calculation_result.dart';
import '../models/land_shape.dart';
import '../models/land_shape_measurement.dart';
import '../models/measurement_method.dart';
import 'result_summary_card.dart';

class CalculationResultBottomSheet extends StatelessWidget {
  const CalculationResultBottomSheet({
    super.key,
    required this.result,
    required this.measurementMethod,
    required this.measurements,
    required this.sectionAreas,
    required this.onSave,
  });

  final CalculationResult result;

  final MeasurementMethod measurementMethod;

  final List<LandShapeMeasurement> measurements;

  final List<double> sectionAreas;

  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          16,
          8,
          16,
          16,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius:
                    BorderRadius.circular(20),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Stack(
                alignment: Alignment.center,
                children: [
                  const Text(
                    'হিসাবের ফলাফল',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.blackColor,
                    ),
                  ),
                  Positioned(
                    right: 0,
                    child: IconButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      icon: const Icon(
                        Icons.close,
                        color: AppColors.blackColor,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 6),

              Center(
                child: Text(
                  'পরিমাপের মাধ্যম: '
                      '${measurementMethod.label}',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // =================================================
              // Parts
              // =================================================

              for (int i = 0;
              i < measurements.length;
              i++) ...[
                _PartResultCard(
                  index: i + 1,
                  shape: measurements[i].shape,
                  squareFeet: sectionAreas[i],
                ),
                if (i < measurements.length - 1)
                  const SizedBox(height: 10),
              ],

              const SizedBox(height: 18),

              // =================================================
              // Total
              // =================================================

              ResultSummaryCard(
                result: result,
              ),

              const SizedBox(height: 16),

              FilledButton(
                onPressed: onSave,
                child: const Row(
                  mainAxisAlignment:
                  MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.save_outlined,
                      size: 18,
                    ),
                    SizedBox(width: 8),
                    Text('সংরক্ষণ করুন'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PartResultCard extends StatelessWidget {
  const _PartResultCard({
    required this.index,
    required this.shape,
    required this.squareFeet,
  });

  final int index;
  final LandShape shape;
  final double squareFeet;

  IconData get icon {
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

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius:
        BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 22,
            color: AppColors.primaryColor,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'অংশ $index · ${shape.label}',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            '${squareFeet.toStringAsFixed(2)} বর্গফুট',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}