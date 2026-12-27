import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';

import '../models/work_step.dart';

/// খাতার পাতা: ধাপ ধরে ধরে লাইন। উত্তরের লাইনে "∴" ও মোটা লেখা থাকে (শুধু রঙে নয়)।
class WorkSheet extends StatelessWidget {
  const WorkSheet({super.key, required this.steps});

  final List<WorkStep> steps;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.zero,
      color: AppColors.selectedCardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final step in steps) _StepBlock(step: step),
            Text(
              context.l10n.guideRoundNote,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepBlock extends StatelessWidget {
  const _StepBlock({required this.step});

  final WorkStep step;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Container(
        padding: const EdgeInsetsDirectional.only(start: 12),
        decoration: const BoxDecoration(
          border: BorderDirectional(
            start: BorderSide(color: AppColors.primaryColor, width: 3),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(
              header: true,
              child: Text(
                step.title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColor,
                ),
              ),
            ),
            const SizedBox(height: 6),
            for (final line in step.lines) _LineText(line: line),
          ],
        ),
      ),
    );
  }
}

class _LineText extends StatelessWidget {
  const _LineText({required this.line});

  final WorkLine line;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        line.isResult ? '∴ ${line.text}' : line.text,
        style: TextStyle(
          fontSize: 16,
          height: 1.4,
          fontWeight: line.isResult ? FontWeight.bold : FontWeight.normal,
          color: AppColors.blackColor,
        ),
      ),
    );
  }
}
