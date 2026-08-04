import 'package:digital_amin/shared/widgets/category_title.dart';
import 'package:flutter/material.dart';

import '../../../../app/app_strings.dart';
import '../../../../shared/widgets/app_bar_widget.dart';
import '../../../../shared/widgets/list_tile_card_view.dart';
import 'models/menu_item.dart';

class MoreScreen extends StatefulWidget {
  const MoreScreen({super.key});

  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> {
  final recordsAndHistory = [
    MenuItem(
      leading: Icons.history,
      title: "Measurement History",
      onTap: () {},
    ),
    MenuItem(
      leading: Icons.star_border_outlined,
      title: "Wish List",
      onTap: () {},
    ),
    MenuItem(
      leading: Icons.compare_arrows_outlined,
      title: "Compare More",
      onTap: () {},
    ),
  ];

  final userAccount = [
    MenuItem(leading: Icons.perm_identity_outlined, title: "Profile", onTap: () {}),
    MenuItem(leading: Icons.settings_outlined, title: "Settings", onTap: () {}),
  ];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          AppBarWidget(title: 'More Screen'),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                CategoryTitle(title: AppStrings.recordsAndHistory),
                const SizedBox(height: 4),
                ListTileCardView(recordsAndHistory: recordsAndHistory),

                const SizedBox(height: 20),

                CategoryTitle(title: 'অ্যাকাউন্ট'),
                const SizedBox(height: 4),
                ListTileCardView(recordsAndHistory: userAccount),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
