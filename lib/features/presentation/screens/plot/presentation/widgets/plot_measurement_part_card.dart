import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/material.dart';

import '../../../calculator/models/measurement_input.dart';
import '../../../calculator/models/measurement_method.dart';
import '../../../calculator/models/measurement_value.dart';
import '../../../calculator/utils/measurement_entry_text.dart';
import 'plot_input_section.dart';

/// প্লটের একটি অংশের মাপের কার্ড: শিরোনাম + ভাগ + প্রতিটি মাপের সারি।
class PlotMeasurementPartCard extends StatelessWidget {
  const PlotMeasurementPartCard({
    super.key,
    required this.title,
    required this.sections,
    required this.method,
  });

  final String title;
  final List<PlotInputSection> sections;
  final MeasurementMethod method;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primaryColor, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            color: AppColors.primaryColor.withValues(alpha: 0.12),
            child: Semantics(
              header: true,
              child: Text(
                title.localized,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColor,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 4, 14, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final section in sections) _SectionView(section, method),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionView extends StatelessWidget {
  const _SectionView(this.section, this.method);

  final PlotInputSection section;
  final MeasurementMethod method;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < section.rows.length; i++) {
      rows.addAll(
        _groupRows(section.rows[i].$1, section.rows[i].$2, first: i == 0),
      );
    }
    if (rows.isEmpty) return const SizedBox.shrink();

    final heading = section.heading;

    // সব ভাগ একই হালকা রঙের গোল বক্সে; শিরোনাম থাকলে (ত্রিভুজ) উপরে বসে।
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 10),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (heading != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Semantics(
                header: true,
                child: Row(
                  children: [
                    const ExcludeSemantics(
                      child: Icon(
                        Icons.change_history,
                        size: 20,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        heading.localized,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ...rows,
        ],
      ),
    );
  }

  List<Widget> _groupRows(
    String name,
    List<MeasurementInput> inputs, {
    required bool first,
  }) {
    final values = <MeasurementValue>[];
    for (final input in inputs) {
      if (input.isEmpty) continue;
      try {
        values.add(input.toValue());
      } on FormatException {
        continue; // ভুল সংরক্ষিত মান বাদ দিয়ে বাকিটা দেখাই।
      }
    }
    if (values.isEmpty) return const [];

    return [
      if (first) const SizedBox(height: 10) else const Divider(height: 18),
      Text(
        name.localized,
        style: const TextStyle(fontSize: 15, color: AppColors.textSecondary),
      ),
      for (final value in values) _EntryRow(value: value, method: method),
    ];
  }
}

class _EntryRow extends StatelessWidget {
  const _EntryRow({required this.value, required this.method});

  final MeasurementValue value;
  final MeasurementMethod method;

  @override
  Widget build(BuildContext context) {
    final entered = MeasurementEntryText.describe(value, method);
    final feet = MeasurementEntryText.asFeetAndInch(value, method);
    final sameAsFeet = method == MeasurementMethod.feet;

    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        children: [
          Text(
            sameAsFeet ? feet : entered,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
          ),
          if (!sameAsFeet) ...[
            const ExcludeSemantics(
              child: Icon(
                Icons.arrow_forward,
                size: 18,
                color: AppColors.textSecondary,
              ),
            ),
            Text(
              feet,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
