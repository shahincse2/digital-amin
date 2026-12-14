import 'package:flutter/material.dart';

import '../../../../../app/app_colors.dart';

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

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 58,
            child: FilledButton(
              onPressed: onCalculate,
              child: Text(
                child,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 12),

        // শুধু আইকন, তাই টুলটিপ দিয়ে নাম বলা হয়েছে (স্ক্রিন-রিডারও পড়ে)।
        Tooltip(
          message: 'সব মুছে নতুন করে শুরু করুন',
          child: SizedBox(
            height: 58,
            width: 80,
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
    );
  }
}
