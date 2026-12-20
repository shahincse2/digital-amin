import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/digit_input_formatter.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/shared/widgets/choice_button.dart';
import 'package:flutter/material.dart';

import '../models/target_area_unit.dart';

/// "মোট জমি" লেখার কার্ড: পরিমাণের ঘর ও এককের বাছাই।
class TargetAreaCard extends StatefulWidget {
  const TargetAreaCard({
    super.key,
    required this.unit,
    required this.onUnitSelected,
    required this.onChanged,
  });

  final TargetAreaUnit unit;
  final ValueChanged<TargetAreaUnit> onUnitSelected;

  /// ঘরের লেখা বদলালে নতুন লেখা দিয়ে ডাকা হয়।
  final ValueChanged<String> onChanged;

  @override
  State<TargetAreaCard> createState() => _TargetAreaCardState();
}

class _TargetAreaCardState extends State<TargetAreaCard> {
  final _controller = TextEditingController();

  /// নির্দেশনার লেখা খোলা আছে কি না; শুরুতে বন্ধ।
  bool _showHelp = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.selectedCardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primaryColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(
              l10n.calcTargetTitle,
              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 12),
          Semantics(
            label: l10n.calcTargetTitle,
            child: TextFormField(
              controller: _controller,
              onChanged: widget.onChanged,
              style: const TextStyle(fontSize: 18),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: const [DigitInputFormatter.decimal()],
              decoration: InputDecoration(
                hintText: '5'.localized,
                hintStyle: const TextStyle(
                  fontSize: 17,
                  color: AppColors.textHint,
                ),
                filled: true,
                fillColor: AppColors.whiteColor,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                constraints: const BoxConstraints(minHeight: 48),
                border: const OutlineInputBorder(),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final unit in TargetAreaUnit.values)
                      ChoiceButton(
                        label: unit.label,
                        selected: unit == widget.unit,
                        onTap: () => widget.onUnitSelected(unit),
                      ),
                  ],
                ),
              ),
              // তীর-চিহ্নের আকারই (নিচে/উপরে) অবস্থা বলে দেয়, রং নয়।
              IconButton(
                tooltip: _showHelp
                    ? l10n.calcTargetHelpHide
                    : l10n.calcTargetHelpShow,
                onPressed: () => setState(() => _showHelp = !_showHelp),
                icon: Icon(
                  _showHelp
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  size: 30,
                ),
                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              ),
            ],
          ),
          if (_showHelp) ...[
            const SizedBox(height: 8),
            Text(
              l10n.calcTargetHelp,
              style: const TextStyle(fontSize: 15, height: 1.4),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.calcTargetShapes,
              style: const TextStyle(
                fontSize: 14,
                height: 1.4,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
