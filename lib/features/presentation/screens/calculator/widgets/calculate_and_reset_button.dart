import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';

import '../../../../../app/app_colors.dart';

/// নিচের দুই বাটন: "হিসাব করুন" এবং রিসেট।
///
/// উচ্চতা ফিক্সড নয় (শুধু সর্বনিম্ন ৫৮)। ফন্ট বড় হলে বাটন লম্বা হয়,
/// লেখা কাটা পড়ে না।
class ActionButtonsRow extends StatelessWidget {
  const ActionButtonsRow({
    super.key,
    required this.onCalculate,
    required this.onReset,
    required this.child,
    required this.icon,
  });

  final String child;
  final VoidCallback onCalculate;
  final IconData icon;
  final VoidCallback onReset;

  static const _minHeight = BoxConstraints(minHeight: 58);

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ConstrainedBox(
              constraints: _minHeight,
              child: FilledButton(
                onPressed: onCalculate,
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14,
                  ),
                ),
                child: Text(
                  child,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    height: 1.4,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // শুধু আইকন, তাই টুলটিপ দিয়ে নাম বলা হয়েছে (স্ক্রিন-রিডারও পড়ে)।
          Tooltip(
            message: context.l10n.calcResetTooltip,
            child: SizedBox(
              width: 80, // প্রস্থ নির্দিষ্ট; উচ্চতা পাশের বাটনের সমান হয়।
              child: FilledButton(
                onPressed: onReset,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.errorColor,
                ),
                child: Icon(icon, size: 26),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
