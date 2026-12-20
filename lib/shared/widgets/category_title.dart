import 'package:flutter/material.dart';

import '../../app/extensions/utils_extension.dart';

class CategoryTitle extends StatelessWidget {
  const CategoryTitle({
    super.key,
    required this.title,
    this.seeAll,
    this.onTap,
  });

  final String title;
  final String? seeAll;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .zero,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: context.theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          if (seeAll != null && seeAll!.isNotEmpty && onTap != null)
            TextButton(
              onPressed: onTap,
              child: Text(
                seeAll!,
                style: context.theme.textTheme.bodySmall?.copyWith(
                  color: context.theme.colorScheme.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
