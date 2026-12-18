import 'package:digital_amin/app/app_colors.dart';
import 'package:flutter/material.dart';

/// আইকন, শিরোনাম, ব্যাখ্যা ও একটি বড় বাটনের কার্ড।
class BackupActionCard extends StatelessWidget {
  const BackupActionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.hint,
    required this.buttonText,
    required this.onPressed,
  });

  final IconData icon;
  final String title;
  final String hint;
  final String buttonText;

  /// `null` হলে বাটন বন্ধ থাকে।
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ExcludeSemantics(
                child: Icon(icon, color: AppColors.primaryColor),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            hint,
            style: const TextStyle(
              fontSize: 15,
              height: 1.5,
              color: AppColors.blackColor,
            ),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: onPressed,
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
            ),
            child: Text(buttonText),
          ),
        ],
      ),
    );
  }
}
