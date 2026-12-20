import 'package:digital_amin/app/app_colors.dart';
import 'package:flutter/material.dart';

/// "কিছু নেই" পাতার কমন নকশা: আইকন, শিরোনাম, কী করতে হবে তার নির্দেশনা
/// এবং চাইলে একটি বড় বাটন। বড় ফন্টে স্ক্রল করে।
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.hint,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String? hint;

  /// দুটোই দিলে নিচে বাটন দেখায়।
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final hintText = hint;
    final label = actionLabel;
    final onPressed = onAction;

    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight - 48),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ExcludeSemantics(
                  child: Icon(icon, size: 60, color: AppColors.emptyIconColor),
                ),
                const SizedBox(height: 14),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
                if (hintText != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    hintText,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.4,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
                if (label != null && onPressed != null) ...[
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: onPressed,
                    icon: const Icon(Icons.add),
                    label: Text(label, style: const TextStyle(fontSize: 17)),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(48, 52),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
