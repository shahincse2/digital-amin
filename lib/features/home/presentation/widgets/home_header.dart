import 'package:digital_amin/core/constants/app_strings.dart';
import 'package:flutter/material.dart';

import '../../../../../app/theme/theme.dart';
import '../../../../../shared/shared.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    this.userName = 'Guest', required this.savedRecords, required this.appVersion,
  });

  final String userName;
  final int savedRecords;
  final String appVersion;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        //----------------------------
        // Greeting
        //----------------------------

        Row(
          children: [

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    _greeting(),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),

                  const SizedBox(
                    height: AppSpacing.xxs,
                  ),

                  Text(
                    userName,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            IconButton(
              onPressed: () {},

              icon: const Icon(
                Icons.notifications_none_rounded,
              ),
            ),
          ],
        ),

        const SizedBox(
          height: AppSpacing.xl,
        ),

        //----------------------------
        // Dashboard Card
        //----------------------------

        AppCard(
          elevation: 2,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Row(
                children: [

                  Container(
                    width: AppSizes.logoSm,
                    height: AppSizes.logoSm,

                    decoration: BoxDecoration(
                      color: scheme.primaryContainer,
                      borderRadius: AppBorderRadius.xl,
                    ),

                    child: Icon(
                      Icons.map_rounded,
                      color: scheme.primary,
                      size: AppSizes.iconXl,
                    ),
                  ),

                  const SizedBox(
                    width: AppSpacing.md,
                  ),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          AppStrings.appName,
                          style: theme.textTheme.titleLarge,
                        ),

                        const SizedBox(
                          height: AppSpacing.xxs,
                        ),

                        Text(
                          AppStrings.appTagline,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(
                height: AppSpacing.xl,
              ),

              const Divider(),

              const SizedBox(
                height: AppSpacing.lg,
              ),

              Row(
                children: [

                  Expanded(
                    child: DashboardStatistics(
                      value: savedRecords.toString(),
                      label: AppStrings.saved,
                    ),
                  ),

                  Expanded(
                    child: DashboardStatistics(
                      value: AppStrings.ready,
                      label: AppStrings.status,
                    ),
                  ),

                  Expanded(
                    child: DashboardStatistics(
                      value: appVersion,
                      label: AppStrings.version,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _greeting() {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return AppStrings.goodMorning;
    }

    if (hour < 17) {
      return AppStrings.goodAfternoon;
    }

    return AppStrings.goodEvening;
  }
}

class DashboardStatistics extends StatelessWidget {
  const DashboardStatistics({
    required this.value,
    required this.label,
  });

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Column(
      children: [

        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(
          height: AppSpacing.xxs,
        ),

        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}