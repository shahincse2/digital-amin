import 'package:digital_amin/core/constants/app_strings.dart';
import 'package:flutter/material.dart';

import '../../../../../app/theme/theme.dart';

class SplashLoadingIndicator extends StatelessWidget {
  const SplashLoadingIndicator({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          width: AppSizes.icon3Xl,
          height: AppSizes.icon3Xl,
          child: CircularProgressIndicator(
            strokeWidth: 3,
          ),
        ),

        const SizedBox(
          height: AppSpacing.lg,
        ),

        Text(
          AppStrings.initializing,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}