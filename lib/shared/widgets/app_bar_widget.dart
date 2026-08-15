import 'package:flutter/material.dart';
import 'package:digital_amin/app/extensions/utils_extension.dart';

import '../../app/app_colors.dart';
import '../../app/app_strings.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget({
    super.key,
    required this.title,
    this.userName,
    this.leadingIcon,
    this.onLeadingPressed,
    this.actionIcon,
    this.onActionPressed,
    this.centerTitle = false,
  });

  final String title;
  final String? userName;
  final bool centerTitle;

  final IconData? leadingIcon;
  final VoidCallback? onLeadingPressed;

  // Action
  final IconData? actionIcon;
  final VoidCallback? onActionPressed;

  @override
  Widget build(BuildContext context) {
    final hasLeading = leadingIcon != null;
    final hasAction = actionIcon != null;

    return Container(
      height: userName != null && userName!.isNotEmpty ? 64 : 52,
      color: AppColors.primaryColor,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // =====================================
          // Center Title
          // =====================================
          // =====================================
          // Center Title
          // =====================================
          if (centerTitle)
            Positioned.fill(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 56),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: context.theme.textTheme.titleLarge?.copyWith(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: context.theme.colorScheme.onPrimary,
                          height: 1,
                        ),
                      ),

                      if (userName != null && userName!.isNotEmpty) ...[
                        const SizedBox(height: 8),

                        Text(
                          '${AppStrings.welcomeNote}$userName',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: context.theme.textTheme.bodyMedium?.copyWith(
                            fontSize: 12,
                            color: context.theme.colorScheme.onPrimary,
                            height: 1,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),

          // =====================================
          // Normal Title
          // =====================================
          if (!centerTitle)
            Positioned(
              left: hasLeading ? 56 : 8,
              right: hasAction ? 56 : 8,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.theme.textTheme.titleLarge?.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: context.theme.colorScheme.onPrimary,
                      height: 1,
                    ),
                  ),

                  if (userName != null && userName!.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      '${AppStrings.welcomeNote}$userName',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.theme.textTheme.bodyMedium?.copyWith(
                        color: context.theme.colorScheme.onPrimary,
                        height: 1,
                      ),
                    ),
                  ],
                ],
              ),
            ),

          // =====================================
          // Leading Icon
          // =====================================
          if (hasLeading)
            Positioned(
              left: 0,
              child: IconButton(
                onPressed: onLeadingPressed,
                icon: Icon(leadingIcon, size: 20),
                color: context.theme.colorScheme.onPrimary,
              ),
            ),

          // =====================================
          // Action Icon
          // =====================================
          if (hasAction)
            Positioned(
              right: 0,
              child: IconButton(
                onPressed: onActionPressed,
                icon: Icon(actionIcon),
                color: context.theme.colorScheme.onPrimary,
              ),
            ),
        ],
      ),
    );
  }
}
