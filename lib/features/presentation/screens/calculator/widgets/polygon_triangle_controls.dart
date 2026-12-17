import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/material.dart';

/// অনিয়মিত জমির নির্দেশনা: জমিকে ত্রিভুজে ভাগ করে মাপতে হয়।
class PolygonHelpCard extends StatelessWidget {
  const PolygonHelpCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.noteBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.noteBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExcludeSemantics(
            child: Icon(Icons.lightbulb_outline, size: 20),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              context.l10n.calcPolygonHelp,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}

/// ত্রিভুজ যোগ ও বাদ দেওয়ার বোতাম।
class PolygonTriangleButtons extends StatelessWidget {
  const PolygonTriangleButtons({
    super.key,
    required this.triangleCount,
    required this.onAdd,
    required this.onRemove,
  });

  final int triangleCount;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: onAdd,
            icon: const Icon(Icons.add),
            label: Text(context.l10n.calcAddTriangle),
          ),
        ),
        if (triangleCount > 1)
          SizedBox(
            width: double.infinity,
            child: TextButton.icon(
              onPressed: onRemove,
              icon: const Icon(Icons.delete_outline),
              label: Text(
                context.l10n.calcRemoveTriangle('$triangleCount'.localized),
              ),
            ),
          ),
      ],
    );
  }
}
