import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/decimal_text.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/material.dart';

import '../../../../../app/app_colors.dart';
import '../models/conversion_result.dart';

class ConverterResultCard extends StatefulWidget {
  const ConverterResultCard({
    super.key,
    required this.result,
    required this.isSelected,
  });

  final ConversionResult result;
  final bool isSelected;

  @override
  State<ConverterResultCard> createState() => _ConverterResultCardState();
}

class _ConverterResultCardState extends State<ConverterResultCard> {
  bool expanded = false;

  /// সর্বোচ্চ ৪ দশমিক, ইউজারের অঙ্কে।
  String _format(double value) =>
      DecimalText.trimmed(value, digits: 4).localized;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1.5,
      margin: EdgeInsets.zero,
      color: widget.isSelected
          ? AppColors.selectedCardColor
          : AppColors.cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          setState(() {
            expanded = !expanded;
          });
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 17),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.result.unit.label,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: widget.isSelected
                            ? FontWeight.bold
                            : FontWeight.w500,
                        color: widget.isSelected
                            ? AppColors.primaryColor
                            : AppColors.blackColor,
                      ),
                    ),
                  ),

                  const SizedBox(width: 8),

                  Text(
                    _format(widget.result.value),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: widget.isSelected
                          ? AppColors.primaryColor
                          : AppColors.blackColor,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Icon(
                    expanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: AppColors.textSecondary,
                  ),
                ],
              ),

              if (expanded) ...[
                const SizedBox(height: 10),
                const Divider(),
                const SizedBox(height: 4),
                Text(
                  context.l10n.converterDetailTitle(
                    widget.result.unit.shortLabel,
                  ),
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
