import 'dart:async';

import 'package:digital_amin/core/clock/clock_provider.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/decimal_text.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../app/app_colors.dart';
import '../../plot/report/report_share.dart';
import '../models/calculation_result.dart';
import '../models/land_shape.dart';
import '../models/land_shape_measurement.dart';
import '../models/measurement_method.dart';
import '../services/land_calculation_service.dart';
import '../utils/calculation_report_builder.dart';
import '../utils/result_share_text.dart';
import '../utils/share_input_lines.dart';
import 'input_line_row.dart';
import 'result_summary_card.dart';

class CalculationResultBottomSheet extends ConsumerWidget {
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

  /// অনিয়মিত জমিতে একাধিক ত্রিভুজ থাকলে প্রতিটির ক্ষেত্রফল; নইলে ফাঁকা।
  List<double> _triangleAreas(LandShapeMeasurement part) {
    if (part.shape != LandShape.polygon) return const [];

    try {
      final areas = const LandCalculationService().polygonTriangleAreas(
        measurement: part,
        method: measurementMethod,
      );
      return areas.length > 1 ? areas : const [];
    } on FormatException {
      return const [];
    }
  }

  /// ফলাফল অন্য অ্যাপে পাঠায়; না পারলে ছোট বার্তা দেখায়।
  /// ফলাফল PDF বা লেখা হিসেবে পাঠায় (আমিনের তথ্যসহ)।
  Future<void> _share(BuildContext context, WidgetRef ref) {
    final parts = [
      for (var i = 0; i < measurements.length; i++)
        SharePart(
          measurements[i].shape,
          sectionAreas[i],
          triangleAreas: _triangleAreas(measurements[i]),
          inputs: ShareInputLines.forPart(measurements[i], measurementMethod),
        ),
    ];

    return shareReport(
      context,
      ref,
      build: (profile, now) => CalculationReportBuilder.build(
        profile: profile,
        now: now,
        method: measurementMethod,
        parts: parts,
        result: result,
      ),
      pdfFileName: CalculationReportBuilder.fileName(ref.read(clockProvider)()),
      pdfShareText: context.l10n.reportCalcShareText,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 5,
                  decoration: BoxDecoration(
                    color: AppColors.handleColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: Text(
                      context.l10n.resultTitle,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.blackColor,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: context.l10n.commonClose,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close, color: AppColors.blackColor),
                  ),
                ],
              ),

              const SizedBox(height: 6),

              Center(
                child: Text(
                  context.l10n.resultMethod(measurementMethod.label),
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // =================================================
              // Parts
              // =================================================
              for (int i = 0; i < measurements.length; i++) ...[
                _PartResultCard(
                  index: i + 1,
                  shape: measurements[i].shape,
                  squareFeet: sectionAreas[i],
                  triangleAreas: _triangleAreas(measurements[i]),
                  inputLines: ShareInputLines.forPart(
                    measurements[i],
                    measurementMethod,
                  ),
                ),
                if (i < measurements.length - 1) const SizedBox(height: 10),
              ],

              const SizedBox(height: 18),

              // =================================================
              // Total
              // =================================================
              ResultSummaryCard(result: result),

              const SizedBox(height: 16),

              FilledButton(
                onPressed: onSave,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.save_outlined, size: 18),
                    const SizedBox(width: 8),
                    Text(context.l10n.commonSave),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              OutlinedButton.icon(
                onPressed: () => unawaited(_share(context, ref)),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                icon: const Icon(Icons.share_outlined, size: 18),
                label: Text(context.l10n.shareButton),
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
    required this.triangleAreas,
    required this.inputLines,
  });

  final int index;
  final LandShape shape;
  final double squareFeet;

  /// অনিয়মিত জমির ত্রিভুজ-ভিত্তিক ভাগ (একটিই ত্রিভুজ হলে ফাঁকা)।
  final List<double> triangleAreas;
  final List<List<String>> inputLines;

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
    final lines = [for (final section in inputLines) ...section];
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExcludeSemantics(
            child: Icon(icon, size: 24, color: AppColors.primaryColor),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.resultPart('$index'.localized, shape.label),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  context.l10n.squareFeetAmount(
                    DecimalText.trimmed(squareFeet).localized,
                  ),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryColor,
                  ),
                ),
                for (var i = 0; i < triangleAreas.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      context.l10n.resultTriangle(
                        '${i + 1}'.localized,
                        DecimalText.trimmed(triangleAreas[i]).localized,
                      ),
                      style: const TextStyle(
                        fontSize: 15,
                        color: AppColors.blackColor,
                      ),
                    ),
                  ),
                if (lines.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  for (final line in lines) InputLineRow(line: line),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
