import 'package:digital_amin/l10n/app_localizations.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/digit_input_formatter.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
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

  List<Widget> _buildFields(AppLocalizations l10n) {
    switch (measurementMethod) {
      case MeasurementMethod.feet:
        return [
          _field(
            controller: input.primaryController,
            hint: '68'.localized,
            unit: l10n.measureFeet,
            width: 85,
          ),
          _unitText(l10n.measureFeet),
          _field(
            controller: input.secondaryController,
            hint: '3'.localized,
            unit: l10n.measureInch,
            width: 75,
          ),
          _unitText(l10n.measureInch),
        ];

      case MeasurementMethod.guniya:
        return [
          _field(
            controller: input.primaryController,
            hint: '2.6'.localized,
            unit: l10n.measureLink,
            width: 95,
          ),
          _unitText(l10n.measureLink),
          _field(
            controller: input.inchController,
            hint: '5'.localized,
            unit: l10n.measureInch,
            width: 75,
          ),
          _unitText(l10n.measureInch),
        ];

      case MeasurementMethod.nol:
        return [
          _field(
            controller: input.primaryController,
            hint: '1'.localized,
            unit: l10n.measureNol,
            width: 75,
          ),
          _unitText(l10n.measureNol),
          _field(
            controller: input.secondaryController,
            hint: '3'.localized,
            unit: l10n.measureHat,
            width: 75,
          ),
          _unitText(l10n.measureHat),
          _field(
            controller: input.inchController,
            hint: '6'.localized,
            unit: l10n.measureInch,
            width: 75,
          ),
          _unitText(l10n.measureInch),
        ];
    }
  }

  String _label(AppLocalizations l10n) {
    switch (measurementMethod) {
      case MeasurementMethod.feet:
        return l10n.fieldSemanticsFeet;

      case MeasurementMethod.guniya:
        return l10n.fieldSemanticsGuniya;

      case MeasurementMethod.nol:
        return l10n.fieldSemanticsNol;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _label(context.l10n),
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
                  children: _buildFields(context.l10n),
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
