import 'package:digital_amin/core/utils/digit_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:digital_amin/app/app_colors.dart';

import '../models/measurement_input.dart';
import '../models/measurement_method.dart';
import 'add_more_field_and_delete_button.dart';

class MeasurementInputFieldWithButton extends StatelessWidget {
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

  InputDecoration _decoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 17, color: AppColors.textHint),
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      constraints: const BoxConstraints(minHeight: 48),
      border: const OutlineInputBorder(),
    );
  }

  /// একটি সংখ্যার ঘর। [unit] স্ক্রিন-রিডারকে বলে ঘরটা কিসের।
  Widget _field({
    required TextEditingController controller,
    required String hint,
    required String unit,
    double width = 80,
  }) {
    return SizedBox(
      width: width,
      child: Semantics(
        label: unit,
        child: TextFormField(
          controller: controller,
          style: const TextStyle(fontSize: 18),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: const [DigitInputFormatter.decimal()],
          textInputAction: TextInputAction.next,
          decoration: _decoration(hint),
        ),
      ),
    );
  }

  Widget _unitText(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 5, right: 8),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
    );
  }

  List<Widget> _buildFields() {
    switch (measurementMethod) {
      case MeasurementMethod.feet:
        return [
          _field(
            controller: input.primaryController,
            hint: '৬৮',
            unit: 'ফুট',
            width: 85,
          ),
          _unitText('ফুট'),
          _field(
            controller: input.secondaryController,
            hint: '৩',
            unit: 'ইঞ্চি',
            width: 75,
          ),
          _unitText('ইঞ্চি'),
        ];

      case MeasurementMethod.guniya:
        return [
          _field(
            controller: input.primaryController,
            hint: '২.৬',
            unit: 'লিংক',
            width: 95,
          ),
          _unitText('লিংক'),
          _field(
            controller: input.inchController,
            hint: '৫',
            unit: 'ইঞ্চি',
            width: 75,
          ),
          _unitText('ইঞ্চি'),
        ];

      case MeasurementMethod.nol:
        return [
          _field(
            controller: input.primaryController,
            hint: '১',
            unit: 'নল',
            width: 75,
          ),
          _unitText('নল'),
          _field(
            controller: input.secondaryController,
            hint: '৩',
            unit: 'হাত',
            width: 75,
          ),
          _unitText('হাত'),
          _field(
            controller: input.inchController,
            hint: '৬',
            unit: 'ইঞ্চি',
            width: 75,
          ),
          _unitText('ইঞ্চি'),
        ];
    }
  }

  String _label() {
    switch (measurementMethod) {
      case MeasurementMethod.feet:
        return 'ফুট/ফিট এর মাপ';

      case MeasurementMethod.guniya:
        return 'গুনিয়া স্কেলের মাপ';

      case MeasurementMethod.nol:
        return 'নলের মাপ';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _label(),
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppColors.blackColor,
          ),
        ),

        const SizedBox(height: 8),

        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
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
