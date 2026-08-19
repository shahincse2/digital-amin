import 'package:flutter/material.dart';

import '../models/measurement_input.dart';
import '../models/measurement_method.dart';
import 'add_more_field_and_delete_button.dart';

class MeasurementInputFieldWithButton
    extends StatelessWidget {
  const MeasurementInputFieldWithButton({
    super.key,
    required this.isAddButton,
    required this.onPressed,
    required this.measurementMethod,
    required this.input,
  });

  final bool isAddButton;
  final VoidCallback onPressed;

  final MeasurementMethod measurementMethod;
  final MeasurementInput input;

  // =========================================================
  // Decoration
  // =========================================================

  InputDecoration _decoration(
      String hint,
      ) {
    return InputDecoration(
      hintText: hint,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 10,
      ),
      border: const OutlineInputBorder(),
    );
  }

  // =========================================================
  // Input Field
  // =========================================================

  Widget _field({
    required TextEditingController controller,
    required String hint,
    double width = 70,
  }) {
    return SizedBox(
      width: width,
      child: TextFormField(
        controller: controller,
        keyboardType:
        const TextInputType.numberWithOptions(
          decimal: true,
        ),
        textInputAction: TextInputAction.next,
        decoration: _decoration(hint),
      ),
    );
  }

  // =========================================================
  // Unit Text
  // =========================================================

  Widget _unitText(
      String text,
      ) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 5,
        right: 8,
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // =========================================================
  // Input Fields
  // =========================================================

  List<Widget> _buildFields() {
    switch (measurementMethod) {
    // =====================================================
    // Feet
    // =====================================================

      case MeasurementMethod.feet:
        return [
          _field(
            controller: input.primaryController,
            hint: '৬৮',
            width: 75,
          ),
          _unitText('ফুট'),

          _field(
            controller: input.secondaryController,
            hint: '৩',
            width: 65,
          ),
          _unitText('ইঞ্চি'),
        ];

    // =====================================================
    // Guniya
    // =====================================================

      case MeasurementMethod.guniya:
        return [
          _field(
            controller: input.primaryController,
            hint: '৬',
            width: 70,
          ),
          _unitText('গুনিয়া'),

          _field(
            controller: input.secondaryController,
            hint: '৫',
            width: 65,
          ),
          _unitText('ফুট'),

          _field(
            controller: input.inchController,
            hint: '৬',
            width: 65,
          ),
          _unitText('ইঞ্চি'),
        ];

    // =====================================================
    // Nol
    // =====================================================

      case MeasurementMethod.nol:
        return [
          _field(
            controller: input.primaryController,
            hint: '১',
            width: 65,
          ),
          _unitText('নল'),

          _field(
            controller: input.secondaryController,
            hint: '৩',
            width: 65,
          ),
          _unitText('হাত'),

          _field(
            controller: input.inchController,
            hint: '৬',
            width: 65,
          ),
          _unitText('ইঞ্চি'),
        ];
    }
  }

  // =========================================================
  // Label
  // =========================================================

  String _label() {
    switch (measurementMethod) {
      case MeasurementMethod.feet:
        return 'ফুট/ফিট এর মাপ';

      case MeasurementMethod.guniya:
        return 'গুনিয়া স্কেলের মাপ';

      case MeasurementMethod.nol:
        return 'নলের মাপ';
    }
  }

  // =========================================================
  // Build
  // =========================================================

  @override
  Widget build(
      BuildContext context,
      ) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        Text(
          _label(),
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),

        const SizedBox(height: 6),

        Row(
          crossAxisAlignment:
          CrossAxisAlignment.center,
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection:
                Axis.horizontal,
                child: Row(
                  mainAxisSize:
                  MainAxisSize.min,
                  children: _buildFields(),
                ),
              ),
            ),

            const SizedBox(width: 8),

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