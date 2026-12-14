import 'package:flutter/material.dart';

import '../../../../../app/app_colors.dart';

/// ইনপুটের পাশের গোল বাটন: শেষ ঘরে "+" (আরেকটি ঘর), অন্য ঘরে "মুছুন"।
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
    final label = isAddButton ? 'আরেকটি মাপের ঘর যোগ করুন' : 'এই মাপের ঘরটি মুছুন';

    return Tooltip(
      message: label,
      child: Semantics(
        button: true,
        label: label,
        excludeSemantics: true,
        onTap: onPressed,
        child: InkWell(
          onTap: onPressed,
          customBorder: const CircleBorder(),
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isAddButton
                  ? const Color(0xffc1efc5)
                  : const Color(0xFFFBE9E7),
            ),
            child: Icon(
              isAddButton ? Icons.add : Icons.delete_outline,
              color: isAddButton
                  ? const Color(0xFF2E7D32)
                  : AppColors.errorColor,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}
