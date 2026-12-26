import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';

import '../../converter/models/land_unit.dart';
import '../../converter/widgets/converter_unit_dropdown.dart';
import 'land_price_card.dart';
import 'price_number_field.dart';

/// দ্বিতীয় কার্ড: কতটুকু জমির মূল্য চাই, ড্রপডাউনে সব একক (কনভার্টারের মতো)।
class LandPriceQuantityCard extends StatelessWidget {
  const LandPriceQuantityCard({
    super.key,
    required this.controller,
    required this.selectedUnit,
    required this.onChanged,
    required this.onUnitChanged,
  });

  final TextEditingController controller;
  final LandUnit selectedUnit;
  final ValueChanged<String> onChanged;
  final ValueChanged<LandUnit> onUnitChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return LandPriceCard(
      title: l10n.landPriceQuantityTitle,
      children: [
        ConverterUnitDropdown(value: selectedUnit, onChanged: onUnitChanged),
        const SizedBox(height: 14),
        PriceNumberField(
          controller: controller,
          label: l10n.landPriceQuantityLabel,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
