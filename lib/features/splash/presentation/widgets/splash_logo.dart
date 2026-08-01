import 'package:digital_amin/core/constants/app_strings.dart';
import 'package:flutter/material.dart';

import '../../../../../app/theme/theme.dart';

class SplashLogo extends StatelessWidget {
  const SplashLogo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          //-----------------------
          // App Logo
          //-----------------------

          SizedBox(
            width: AppSizes.logoXl,
            height: AppSizes.logoXl,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: AppBorderRadius.xxl,
              ),
              child: const Icon(
                Icons.map,
                color: AppColors.white,
                size: AppSizes.icon3Xl,
              ),
            ),
          ),

          const SizedBox(
            height: AppSpacing.xl,
          ),

          //-----------------------
          // App Name
          //-----------------------

          Text(
            AppStrings.appName,
            style: AppTextStyles.headlineLarge.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(
            height: AppSpacing.sm,
          ),

          //-----------------------
          // Tagline
          //-----------------------

          Text(
            AppStrings.appTagline,

            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.textSecondary,
            ),

            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}