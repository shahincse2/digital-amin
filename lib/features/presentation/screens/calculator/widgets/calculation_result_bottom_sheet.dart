import 'package:flutter/material.dart';

import '../../../../../app/app_colors.dart';
import '../models/calculation_result.dart';
import '../models/measurement_input.dart';
import '../models/measurement_method.dart';
import 'result_measurement_card.dart';
import 'result_summary_card.dart';

class CalculationResultBottomSheet extends StatelessWidget {
  const CalculationResultBottomSheet({
    super.key,
    required this.result,
    required this.measurementMethod,
    required this.lengthInputs,
    required this.widthInputs,
  });

  final CalculationResult result;
  final MeasurementMethod measurementMethod;

  final List<MeasurementInput> lengthInputs;
  final List<MeasurementInput> widthInputs;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // =========================
              // Drag Handle
              // =========================
              Center(
                child: Container(
                  width: 42,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // =========================
              // Header
              // =========================

              // =========================
              // Header
              // =========================
              Stack(
                alignment: Alignment.center,
                children: [
                  const Center(
                    child: Text(
                      'হিসাবের ফলাফল',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.blackColor,
                      ),
                    ),
                  ),

                  Positioned(
                    right: 0,
                    child: IconButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      tooltip: 'বন্ধ করুন',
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
                  style: const TextStyle(fontSize: 14, color: Colors.black54),
                ),
              ),

              const SizedBox(height: 20),

              // =========================
              // Length
              // =========================
              ResultMeasurementCard(
                title: 'দৈর্ঘ্য',
                inputs: lengthInputs,
                measurementMethod: measurementMethod,
              ),

              const SizedBox(height: 14),

              // =========================
              // Width
              // =========================
              ResultMeasurementCard(
                title: 'প্রস্থ',
                inputs: widthInputs,
                measurementMethod: measurementMethod,
              ),

              const SizedBox(height: 20),

              // =========================
              // Result
              // =========================
              ResultSummaryCard(result: result),

              const SizedBox(height: 16),

              // =========================
              // Save
              // =========================
              FilledButton(
                onPressed: () {
                  //TODO: Save Result to Database or File
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.save_outlined, size: 18),
                    SizedBox(width: 8),
                    Text('সেভ করুন'),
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
