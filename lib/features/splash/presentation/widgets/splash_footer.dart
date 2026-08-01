import 'package:flutter/material.dart';

import '../../../../../app/theme/theme.dart';
import '../../../../../core/core.dart';

class SplashFooter extends StatelessWidget {
  const SplashFooter({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          //TODO: Replace with version from pubspec.yaml
          'Version 1.0.0',
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textSecondary,
          ),
        ),

        const SizedBox(
          height: AppSpacing.xs,
        ),

        Text(
          AppStrings.copyright,
          style: AppTextStyles.labelMedium.copyWith(
            color: AppColors.textDisabled,
          ),
        ),
      ],
    );
  }
}