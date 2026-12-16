import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/material.dart';

import '../../../calculator/models/measurement_input.dart';
import '../../../calculator/models/measurement_method.dart';
import '../../../calculator/utils/measurement_entry_text.dart';
import '../../domain/entities/plot.dart';
import 'plot_input_section.dart';
import 'plot_measurement_part_card.dart';

/// প্লটের সব অংশের মাপ দেখায়: ইউজারের দেওয়া একক + ফুট-ইঞ্চিতে রূপান্তর।
///
/// অনিয়মিত জমির প্রতিটি ত্রিভুজ আলাদা ভাগে দেখানো হয়।
/// উদাহরণ: `6.8 গুনিয়া  →  68 ফুট 0 ইঞ্চি`
class PlotMeasurementInfo extends StatelessWidget {
  const PlotMeasurementInfo({super.key, required this.plot});

  final Plot plot;

  @override
  Widget build(BuildContext context) {
    final cards = _cards();

    if (cards.isEmpty) {
      return const Text(
        'কোনো পরিমাপের তথ্য নেই',
        style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
      );
    }

    final note = MeasurementEntryText.unitNote(plot.measurementMethod);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'মাপের পদ্ধতি: ${plot.measurementMethod.label}'
                  '${note == null ? '' : ' ($note)'}'
              .localized,
          style: const TextStyle(fontSize: 15, color: AppColors.textSecondary),
        ),
        for (final card in cards) ...[const SizedBox(height: 10), card],
      ],
    );
  }

  List<Widget> _cards() {
    final parts = (plot.measurementSection?.parts ?? const [])
        .where((part) => part.hasInput)
        .toList();

    if (parts.isNotEmpty) {
      return [
        for (var i = 0; i < parts.length; i++)
          PlotMeasurementPartCard(
            title: parts.length > 1
                ? 'অংশ ${i + 1} • ${parts[i].shape.label}'
                : parts[i].shape.label,
            sections: PlotInputSection.fromPart(parts[i]),
            method: plot.measurementMethod,
          ),
      ];
    }

    // পুরনো প্লট: শুধু দৈর্ঘ্য ও প্রস্থ সংরক্ষিত আছে।
    final legacy = [
      ('দৈর্ঘ্য', plot.lengthInputs ?? const <MeasurementInput>[]),
      ('প্রস্থ', plot.widthInputs ?? const <MeasurementInput>[]),
    ].where((group) => group.$2.any((input) => !input.isEmpty)).toList();

    if (legacy.isEmpty) return const [];

    return [
      PlotMeasurementPartCard(
        title: 'মাপ',
        sections: [PlotInputSection(rows: legacy)],
        method: plot.measurementMethod,
      ),
    ];
  }
}
