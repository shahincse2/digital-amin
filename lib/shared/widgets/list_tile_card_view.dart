import 'package:digital_amin/shared/widgets/list_tile_card.dart';
import 'package:flutter/material.dart';

class ListTileCardView extends StatelessWidget {
  const ListTileCardView({super.key, required this.recordsAndHistory});

  final List<Map<String, dynamic>> recordsAndHistory;
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade300),
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: recordsAndHistory.length,
        itemBuilder: (context, index) {
          final item = recordsAndHistory[index];

          final leading = item['leading'] as IconData;
          final title = item['title'] as String;
          final onTap = item['onTap'] as VoidCallback;

          return ListTileCard(
            leading: leading,
            title: title,
            onTap: onTap,
          );
        },
        separatorBuilder: (context, index) => Divider(
          color: Colors.grey,
          thickness: 0.5,
          height: 0.6,
          indent: 16,
          endIndent: 16,
        ),
      ),
    );
  }
}
