import 'package:digital_amin/shared/widgets/choice_button.dart';
import 'package:flutter/material.dart';

/// দুটি মোডের একটি বাছাই (যেমন "ভূমি + উচ্চতা" / "৩ বাহু")।
///
/// বাছাই করা মোডে ✓ চিহ্ন থাকে; বড় ফন্টে বাটন নিচের লাইনে নেমে যায়।
class MeasurementModeSelector extends StatelessWidget {
  const MeasurementModeSelector({
    super.key,
    required this.firstLabel,
    this.centered = false,
    required this.secondLabel,
    required this.secondSelected,
    required this.onChanged,
    this.title,
  });

  /// ঐচ্ছিক শিরোনাম (যেমন "হিসাবের ধরন")।
  final String? title;
  final String firstLabel;

  /// `true` হলে বাটনগুলো মাঝখানে বসে।
  final bool centered;
  final String secondLabel;

  /// `true` হলে দ্বিতীয় মোড বাছাই করা।
  final bool secondSelected;

  /// নতুন বাছাই জানায়: `true` = দ্বিতীয় মোড।
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: centered
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Semantics(
            header: true,
            child: Text(
              title!,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 8),
        ],
        Wrap(
          alignment: centered ? WrapAlignment.center : WrapAlignment.start,
          spacing: 8,
          runSpacing: 8,
          children: [
            ChoiceButton(
              label: firstLabel,
              selected: !secondSelected,
              onTap: () => onChanged(false),
            ),
            ChoiceButton(
              label: secondLabel,
              selected: secondSelected,
              onTap: () => onChanged(true),
            ),
          ],
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
