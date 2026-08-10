import 'package:flutter/material.dart';

import 'add_more_field_and_delete_button.dart';

class MeasurementInputFieldWithButton extends StatelessWidget {
  const MeasurementInputFieldWithButton({
    super.key,
    required this.isAddButton,
    required this.onPressed,
    required this.measurementLabel,
    required this.controller,
    this.hintText,
    this.onChanged,
  });

  final bool isAddButton;
  final VoidCallback onPressed;
  final String measurementLabel;
  final TextEditingController controller;
  final String? hintText;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          measurementLabel,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),

        const SizedBox(height: 6),

        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: controller,
                keyboardType:
                const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onChanged: onChanged,
                decoration: InputDecoration(
                  hintText: hintText,
                ),
              ),
            ),

            const SizedBox(width: 12),

            AddMoreFieldAndDeleteButton(
              onPressed: onPressed,
              isAddButton: isAddButton,
            ),
          ],
        ),
      ],
    );
  }
}