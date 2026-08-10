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
            height: 52,
            child: FilledButton(
              onPressed: onCalculate,
              child: Text(
                child,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),

        const SizedBox(width: 12),

        SizedBox(
          height: 52,
          width: 80,
          child: FilledButton(
            onPressed: onReset,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.errorColor
            ),
            child: Icon(icon, size: 22),
          ),
        ),
      ],
    );
  }
}
