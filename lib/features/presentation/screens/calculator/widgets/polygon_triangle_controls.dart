import 'package:flutter/material.dart';
import 'package:digital_amin/app/app_colors.dart';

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
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.lightbulb_outline, size: 20),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'অনিয়মিত জমিতে কর্ণ টেনে জমিকে ত্রিভুজে ভাগ করুন। '
              'প্রতিটি ত্রিভুজের ৩টি বাহুর মাপ দিন।',
              style: TextStyle(fontSize: 14),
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
            label: const Text('আরেকটি ত্রিভুজ যোগ করুন'),
          ),
        ),
        if (triangleCount > 1)
          SizedBox(
            width: double.infinity,
            child: TextButton.icon(
              onPressed: onRemove,
              icon: const Icon(Icons.delete_outline),
              label: Text('ত্রিভুজ $triangleCount বাদ দিন'),
            ),
          ),
      ],
    );
  }
}
