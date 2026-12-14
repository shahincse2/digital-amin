import 'package:flutter/material.dart';

import '../../../../../app/app_colors.dart';

class AddMoreFieldAndDeleteButton extends StatelessWidget {
  const AddMoreFieldAndDeleteButton({
    super.key,
    required this.onPressed,
    required this.isAddButton,
  });

  final VoidCallback onPressed;
  final bool isAddButton;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(25),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isAddButton ? const Color(0xffc1efc5) : const Color(0xFFFBE9E7),
        ),
        child: Icon(
          isAddButton ? Icons.add : Icons.delete_outline,
          color: isAddButton ? const Color(0xFF2E7D32) : AppColors.errorColor,
          size: 22,
        ),
      ),
    );
  }
}
