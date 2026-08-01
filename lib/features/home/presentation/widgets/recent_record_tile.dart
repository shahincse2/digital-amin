import 'package:flutter/material.dart';

import '../../../../../app/theme/theme.dart';
import '../../../../../shared/widgets/widgets.dart';

class RecentRecordTile extends StatelessWidget {
  const RecentRecordTile({
    super.key,
    required this.dagNumber,
    required this.area,
    required this.unit,
    this.onTap,
  });

  final String dagNumber;
  final String area;
  final String unit;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return AppCard(
      onTap: onTap,
      child: ListTile(
        contentPadding: EdgeInsets.zero,

        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: scheme.primaryContainer,
            borderRadius: AppBorderRadius.card,
          ),
          child: Icon(
            Icons.map_outlined,
            color: scheme.primary,
          ),
        ),

        title: Text(
          'Dag No. $dagNumber',
          style: theme.textTheme.titleMedium,
        ),

        subtitle: Text(
          '$area $unit',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),

        trailing: const Icon(
          Icons.chevron_right_rounded,
        ),
      ),
    );
  }
}