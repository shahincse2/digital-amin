import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/settings/settings_provider.dart';
import 'package:digital_amin/core/utils/number_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../converter/models/land_unit.dart';
import '../../converter/widgets/converter_unit_dropdown.dart';
import '../../land_price/widgets/land_price_card.dart';
import '../../land_price/widgets/price_number_field.dart';
import '../services/convert_work.dart';
import 'guide_output.dart';

/// একক রূপান্তর: পরিমাণ + কোন একক থেকে কোন এককে।
class GuideConvertSection extends ConsumerStatefulWidget {
  const GuideConvertSection({super.key});

  @override
  ConsumerState<GuideConvertSection> createState() => _State();
}

class _State extends ConsumerState<GuideConvertSection> {
  final TextEditingController _amount = TextEditingController();
  LandUnit _from = LandUnit.katha;
  LandUnit _to = LandUnit.shotok;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final units = ref.watch(landUnitSystemProvider);
    final amount = NumberParser.tryParse(_amount.text);

    return Column(
      children: [
        LandPriceCard(
          title: l10n.converterModeConvert,
          children: [
            PriceNumberField(
              controller: _amount,
              label: l10n.guideAmount,
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            Text(l10n.guideFromUnit, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 6),
            ConverterUnitDropdown(
              value: _from,
              onChanged: (unit) => setState(() => _from = unit),
            ),
            const SizedBox(height: 12),
            Text(l10n.guideToUnit, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 6),
            ConverterUnitDropdown(
              value: _to,
              onChanged: (unit) => setState(() => _to = unit),
            ),
          ],
        ),
        const SizedBox(height: 14),
        GuideOutput(
          makeSteps: amount == null
              ? null
              : () => convertWork(
                  amount: amount,
                  from: _from,
                  to: _to,
                  units: units,
                ),
        ),
      ],
    );
  }
}
