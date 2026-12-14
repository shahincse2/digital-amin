import 'package:digital_amin/app/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../calculator/models/measurement_input.dart';
import '../../../calculator/models/measurement_method.dart';
import '../../../calculator/models/measurement_value.dart';
import '../../../calculator/utils/measurement_entry_text.dart';
import '../../domain/entities/plot.dart';

/// প্লটের সব অংশের মাপ দেখায়: ইউজারের দেওয়া একক + ফুট-ইঞ্চিতে রূপান্তর।
///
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
        style: TextStyle(fontSize: 14, color: Colors.blueGrey),
      );
    }

    final note = MeasurementEntryText.unitNote(plot.measurementMethod);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'মাপের পদ্ধতি: ${plot.measurementMethod.label}'
          '${note == null ? '' : ' ($note)'}',
          style: const TextStyle(fontSize: 13, color: Colors.blueGrey),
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
          _PartCard(
            title: parts.length > 1
                ? 'অংশ ${i + 1} • ${parts[i].shape.label}'
                : parts[i].shape.label,
            groups: [
              for (final group in parts[i].groups) (group.title, group.inputs),
            ],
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
      _PartCard(title: 'মাপ', groups: legacy, method: plot.measurementMethod),
    ];
  }
}

class _PartCard extends StatelessWidget {
  const _PartCard({
    required this.title,
    required this.groups,
    required this.method,
  });

  final String title;
  final List<(String, List<MeasurementInput>)> groups;
  final MeasurementMethod method;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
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
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryColor,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < groups.length; i++)
                  ..._groupRows(groups[i].$1, groups[i].$2, divider: i > 0),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _groupRows(
    String name,
    List<MeasurementInput> inputs, {
    required bool divider,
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
      if (divider) const Divider(height: 18) else const SizedBox(height: 10),
      Text(name, style: const TextStyle(fontSize: 14, color: Colors.blueGrey)),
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
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          if (!sameAsFeet) ...[
            const Icon(Icons.arrow_forward, size: 17, color: Colors.black45),
            Text(
              feet,
              style: const TextStyle(
                fontSize: 15,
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
