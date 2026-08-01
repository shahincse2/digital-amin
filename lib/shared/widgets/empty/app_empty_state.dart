import 'package:digital_amin/app/theme/tokens/app_insets.dart';
import 'package:digital_amin/app/theme/tokens/app_spacing.dart';
import 'package:digital_amin/shared/widgets/buttons/app_button.dart';
import 'package:flutter/material.dart';


class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    super.key,
    required this.title,
    required this.message,
    this.icon = Icons.inbox_outlined,
    this.buttonText,
    this.onPressed,
  });

  final String title;
  final String message;
  final IconData icon;

  final String? buttonText;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Center(
      child: Padding(
        padding: AppInsets.screen,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 72,
              color: scheme.primary,
            ),

            const SizedBox(
              height: AppSpacing.lg,
            ),

            Text(
              title,
              style: theme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),

            const SizedBox(
              height: AppSpacing.sm,
            ),

            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),

            if (buttonText != null) ...[
              const SizedBox(
                height: AppSpacing.xl,
              ),

              AppButton.filled(
                text: buttonText!,
                onPressed: onPressed,
              ),
            ],
          ],
        ),
      ),
    );
  }
}