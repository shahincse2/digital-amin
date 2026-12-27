import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/number_parser.dart';
import 'package:flutter/material.dart';

import '../../calculator/models/measurement_method.dart';
import '../../calculator/models/measurement_value.dart';
import '../../land_price/widgets/land_price_card.dart';
import '../../land_price/widgets/price_number_field.dart';
import '../services/length_work.dart';
import 'guide_output.dart';

/// মাপের একক: ফুট / গুনিয়া / নল বেছে ঘরগুলোতে মাপ লেখা।
class GuideLengthSection extends StatefulWidget {
  const GuideLengthSection({super.key});

  @override
  State<GuideLengthSection> createState() => _State();
}

class _State extends State<GuideLengthSection> {
  final List<TextEditingController> _fields = List.generate(
    3,
    (_) => TextEditingController(),
  );
  MeasurementMethod _method = MeasurementMethod.nol;

  @override
  void dispose() {
    for (final field in _fields) {
      field.dispose();
    }
    super.dispose();
  }

  /// এই মাধ্যমের ঘরগুলোর নাম, ক্রমে।
  List<String> _labels() {
    final l10n = context.l10n;
    return switch (_method) {
      MeasurementMethod.feet => [l10n.measureFeet, l10n.measureInch],
      MeasurementMethod.guniya => [l10n.measureLink, l10n.measureInch],
      MeasurementMethod.nol => [
        l10n.measureNol,
        l10n.measureHat,
        l10n.measureInch,
      ],
    };
  }

  double _read(int index) => index < _fields.length
      ? NumberParser.tryParse(_fields[index].text) ?? 0
      : 0;

  MeasurementValue _value() => switch (_method) {
    MeasurementMethod.feet => MeasurementValue(
      primary: _read(0),
      secondary: _read(1),
    ),
    MeasurementMethod.guniya => MeasurementValue(
      primary: _read(0),
      inch: _read(1),
    ),
    MeasurementMethod.nol => MeasurementValue(
      primary: _read(0),
      secondary: _read(1),
      inch: _read(2),
    ),
  };

  @override
  Widget build(BuildContext context) {
    final labels = _labels();
    final value = _value();

    return Column(
      children: [
        LandPriceCard(
          title: context.l10n.guideSectionLength,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final method in MeasurementMethod.values)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 8),
                      child: ChoiceChip(
                        label: Text(
                          method.shortLabel,
                          style: const TextStyle(fontSize: 16),
                        ),
                        selected: method == _method,
                        onSelected: (_) => setState(() => _method = method),
                      ),
                    ),
                ],
              ),
            ),
            for (var i = 0; i < labels.length; i++) ...[
              const SizedBox(height: 12),
              PriceNumberField(
                controller: _fields[i],
                label: labels[i],
                onChanged: (_) => setState(() {}),
              ),
            ],
          ],
        ),
        const SizedBox(height: 14),
        GuideOutput(
          makeSteps: value.isEmpty
              ? null
              : () => lengthWork(method: _method, value: value),
        ),
      ],
    );
  }
}
