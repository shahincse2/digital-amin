import 'package:flutter/material.dart';

import '../../../../../app/app_colors.dart';
import '../models/land_unit.dart';
import 'converter_unit_dropdown.dart';

class ConverterInputCard
    extends StatelessWidget {
  const ConverterInputCard({
    super.key,
    required this.selectedUnit,
    required this.controller,
    required this.onUnitChanged,
    required this.onChanged,
  });

  final LandUnit selectedUnit;

  final TextEditingController
  controller;

  final ValueChanged<LandUnit>
  onUnitChanged;

  final ValueChanged<String>
  onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.zero,
      shape:
      RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(18),
      ),
      child: Padding(
        padding:
        const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            const Text(
              'ইউনিট এবং পরিমাণ নির্বাচন করুন:',
              style: TextStyle(
                fontSize: 20,
                fontWeight:
                FontWeight.bold,
                color:
                AppColors.blackColor,
              ),
            ),

            const SizedBox(
              height: 16,
            ),

            ConverterUnitDropdown(
              value: selectedUnit,
              onChanged:
              onUnitChanged,
            ),

            const SizedBox(
              height: 14,
            ),

            TextField(
              controller: controller,
              keyboardType:
              const TextInputType
                  .numberWithOptions(
                decimal: true,
              ),
              onChanged: onChanged,
              decoration:
              InputDecoration(
                labelText:
                'পরিমাণ ইনপুট দিন',
                border:
                OutlineInputBorder(
                  borderRadius:
                  BorderRadius
                      .circular(24),
                ),
                enabledBorder:
                OutlineInputBorder(
                  borderRadius:
                  BorderRadius
                      .circular(24),
                ),
                focusedBorder:
                OutlineInputBorder(
                  borderRadius:
                  BorderRadius
                      .circular(24),
                  borderSide:
                  const BorderSide(
                    width: 1.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}