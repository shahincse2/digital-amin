import 'package:flutter/material.dart';
import 'package:digital_amin/app/app_colors.dart';

import '../models/land_unit.dart';

class ConverterUnitDropdown
    extends StatelessWidget {
  const ConverterUnitDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final LandUnit value;

  final ValueChanged<LandUnit>
  onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<
        LandUnit>(
      initialValue: value,
      isExpanded: true,

      decoration:
      InputDecoration(
        contentPadding:
        const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),
        border:
        OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(24),
        ),
        enabledBorder:
        OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(24),
          borderSide:
          const BorderSide(
            color: AppColors.textSecondary,
          ),
        ),
        focusedBorder:
        OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(24),
          borderSide:
          const BorderSide(
            width: 1.5,
          ),
        ),
      ),

      icon: const Icon(
        Icons.keyboard_arrow_down,
      ),

      items: LandUnit.values.map(
            (unit) {
          return DropdownMenuItem<
              LandUnit>(
            value: unit,
            child: Text(
              unit.label,
              style:
              const TextStyle(
                fontSize: 17,
              ),
            ),
          );
        },
      ).toList(),

      onChanged: (unit) {
        if (unit != null) {
          onChanged(unit);
        }
      },
    );
  }
}