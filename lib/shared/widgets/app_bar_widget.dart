import 'package:flutter/material.dart';
import 'package:digital_amin/app/extensions/utils_extension.dart';

import '../../app/app_colors.dart';
import '../../app/app_strings.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget({
    super.key,
    required this.title,
    this.userName,
    this.icon,
    this.leading,
    this.onPressed,
    this.actionIcon,
    this.onActionPressed,
  });

  final String title;
  final String? userName;

  final Icon? icon;

  final IconData? leading;
  final VoidCallback? onPressed;

  // Action
  final IconData? actionIcon;
  final VoidCallback? onActionPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: userName != null && userName!.isNotEmpty ? 64 : 52,
      color: AppColors.primaryColor,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              if (leading != null)
                IconButton(
                  onPressed: onPressed,
                  icon: Icon(leading, size: 18),
                  color: context.theme.colorScheme.onPrimary,
                ),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 4,
                    horizontal: 8,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: context.theme.textTheme.titleLarge?.copyWith(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: context.theme.colorScheme.onPrimary,
                          height: 1,
                        ),
                      ),

                      const SizedBox(height: 2),

                      if (userName != null && userName!.isNotEmpty)
                        Text(
                          '${AppStrings.welcomeNote}$userName',
                          style: context.theme.textTheme.bodyMedium?.copyWith(
                            color: context.theme.colorScheme.onPrimary,
                            height: 1,
                          ),
                        ),
                    ],
                  ),
                ),
              ),

              // =====================================
              // Action Icon
              // =====================================
              if (actionIcon != null)
                IconButton(
                  onPressed: onActionPressed,
                  icon: Icon(actionIcon),
                  color: context.theme.colorScheme.onPrimary,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
