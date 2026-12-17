import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/digit_input_formatter.dart';
import 'package:flutter/material.dart';

import '../../../../../app/app_colors.dart';
import '../models/land_unit.dart';
import 'converter_unit_dropdown.dart';

class ConverterInputCard extends StatelessWidget {
  const ConverterInputCard({
    super.key,
    required this.selectedUnit,
    required this.controller,
    required this.onUnitChanged,
    required this.onChanged,
  });

  final LandUnit selectedUnit;
  final TextEditingController controller;
  final ValueChanged<LandUnit> onUnitChanged;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.converterSelectUnit,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.blackColor,
              ),
            ),
            const SizedBox(height: 16),
            ConverterUnitDropdown(
              value: selectedUnit,
              onChanged: onUnitChanged,
            ),
            const SizedBox(height: 14),
            TextField(
              controller: controller,
              style: const TextStyle(fontSize: 20),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              // শুধু সংখ্যা; বাংলা বা ইংরেজি যেকোনো অঙ্ক লেখা যায়।
              inputFormatters: const [DigitInputFormatter.decimal()],
              onChanged: onChanged,
              decoration: InputDecoration(
                labelText: context.l10n.converterAmountLabel,
                labelStyle: const TextStyle(fontSize: 17),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(width: 1.5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
