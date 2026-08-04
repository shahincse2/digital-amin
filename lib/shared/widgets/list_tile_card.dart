import 'package:flutter/material.dart';

import '../../app/extensions/utils_extension.dart';

class ListTileCard extends StatelessWidget {
  const ListTileCard({
    super.key,
    required this.leading,
    required this.title,
    required this.onTap,
  });

  final IconData leading;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: .start,
          children: [
            const SizedBox(width: 8),
            Icon(leading,),
            const SizedBox(width: 4),
            Text(
              title,
              style: context.theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        IconButton(
          onPressed: onTap,
          icon: Icon(Icons.arrow_forward_ios_outlined, size: 14),
        ),
      ],
    );
  }
}
