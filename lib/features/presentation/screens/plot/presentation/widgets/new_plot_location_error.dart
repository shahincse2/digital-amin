import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';
import 'package:digital_amin/app/app_colors.dart';

class NewPlotLocationError extends StatelessWidget {
  const NewPlotLocationError({
    super.key,
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.location_off_outlined,
              size: 42,
              color: AppColors.textSecondary,
            ),

            const SizedBox(height: 12),

            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textSecondary),
            ),

            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: onRetry,
              child: Text(context.l10n.commonRetry),
            ),
          ],
        ),
      ),
    );
  }
}
