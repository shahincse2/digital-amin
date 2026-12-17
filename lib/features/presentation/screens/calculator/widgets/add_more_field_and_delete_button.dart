import 'package:digital_amin/core/l10n/l10n_context.dart';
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
    final l10n = context.l10n;
    final label = isAddButton ? l10n.calcAddField : l10n.calcRemoveField;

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
                  ? AppColors.primaryColor
                  : AppColors.dangerBackground,
            ),
            child: Icon(
              isAddButton ? Icons.add : Icons.delete_outline,
              color: isAddButton ? AppColors.whiteColor : AppColors.errorColor,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}
