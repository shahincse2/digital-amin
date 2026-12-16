import 'package:digital_amin/shared/widgets/list_tile_card.dart';
import 'package:flutter/material.dart';

import '../../app/app_colors.dart';
import '../../features/presentation/screens/more/models/menu_item.dart';

class ListTileCardView extends StatelessWidget {
  const ListTileCardView({super.key, required this.recordsAndHistory});

  final List<MenuItem> recordsAndHistory;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 2,
      color: AppColors.cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.borderColor),
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: recordsAndHistory.length,
        itemBuilder: (context, index) {
          final item = recordsAndHistory[index];

          final leading = item.leading;
          final title = item.title;
          final onTap = item.onTap;

          return ListTileCard(leading: leading, title: title, onTap: onTap);
        },
        separatorBuilder: (context, index) => const Divider(
          color: AppColors.textSecondary,
          thickness: 0.5,
          height: 0.6,
          indent: 16,
          endIndent: 16,
        ),
      ),
    );
  }
}
