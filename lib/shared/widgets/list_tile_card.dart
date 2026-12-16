import 'package:flutter/material.dart';
import 'package:digital_amin/app/app_colors.dart';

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
    return ListTile(
      onTap: onTap,
      minTileHeight: 60,
      leading: Icon(leading, color: AppColors.textSecondary, size: 28),
      title: Text(
        title,
        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 18,
        color: AppColors.textSecondary,
      ),
    );
  }
}
