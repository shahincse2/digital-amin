import 'package:digital_amin/core/constants/app_strings.dart';
import 'package:flutter/material.dart';

import '../../../../../app/theme/theme.dart';
import '../../../../../shared/shared.dart';

class RecentRecords extends StatelessWidget {
  const RecentRecords({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppSectionHeader(
          title: AppStrings.recentRecords,
          actionText: AppStrings.seeAll,
          onActionPressed: () {},
        ),

        const SizedBox(
          height: AppSpacing.md,
        ),

        _RecentRecordTile(
          title: 'Dag No: 152',
          subtitle: '12.35 Shotok',
          onTap: () {},
        ),

        const SizedBox(
          height: AppSpacing.md,
        ),

        _RecentRecordTile(
          title: 'Dag No: 220',
          subtitle: '8.50 Shotok',
          onTap: () {},
        ),
      ],
    );
  }
}

class _RecentRecordTile extends StatelessWidget {
  const _RecentRecordTile({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      elevation: 2,
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: AppSizes.avatarMd,
            height: AppSizes.avatarMd,
            decoration: BoxDecoration(
              color: Theme.of(context)
                  .colorScheme
                  .primary
                  .withValues(alpha: 0.12),
              borderRadius: AppBorderRadius.md,
            ),
            child: Icon(
              Icons.description_outlined,
              color: Theme.of(context).colorScheme.primary,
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
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),

                const SizedBox(
                  height: AppSpacing.xxs,
                ),

                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),

          const Icon(
            Icons.chevron_right_rounded,
          ),
        ],
      ),
    );
  }
}