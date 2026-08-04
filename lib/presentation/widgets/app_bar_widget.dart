import 'package:flutter/material.dart';
import 'package:digital_amin/app/extensions/utils_extension.dart';

import '../../app/app_colors.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primary,
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ডিজিটাল আমিন',
                    style: context.theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: context.theme.colorScheme.onPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'স্বাগতম, আমিন সাহেব',
                    style: context.theme.textTheme.titleSmall?.copyWith(
                      color: context.theme.colorScheme.onPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications_outlined),
            color: context.theme.colorScheme.onPrimary,
          ),
        ],
      ),
    );
  }
}