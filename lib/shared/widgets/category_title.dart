import 'package:flutter/material.dart';
class CategoryTitle extends StatelessWidget {
  const CategoryTitle({
    super.key,
    required this.theme,
    required this.title,
    this.seeAll,
    this.onTap,
  });

  final ThemeData theme;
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
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          if (seeAll != null && seeAll!.isNotEmpty && onTap != null)
            TextButton(
              onPressed: onTap,
              child: Text(
                seeAll!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
        ],
      ),
    );
  }
}