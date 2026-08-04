import 'package:digital_amin/shared/widgets/category_title.dart';
import 'package:flutter/material.dart';

import '../../../../app/app_strings.dart';
import '../../../../shared/widgets/app_bar_widget.dart';
import '../../../../shared/widgets/list_tile_card_view.dart';

class MoreScreen extends StatefulWidget {
  const MoreScreen({super.key});

  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> {
  final List<Map<String, dynamic>> recordsAndHistory = [
    {
      "leading": Icons.history,
      "title": "Measurement History",
      "onTap": () {},
    },
    {
      "leading": Icons.star_border_outlined,
      "title": "Wish List",
      "onTap": () {},
    },
    {
      "leading": Icons.compare_arrows_outlined,
      "title": "Compare More",
      "onTap": () {},
    },
  ];

  final List<Map<String, dynamic>> userAccount = [
    {
      "leading": Icons.person,
      "title": "Profile",
      "onTap": () {},
    },
    {
      "leading": Icons.settings_outlined,
      "title": "Settings",
      "onTap": () {},
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          AppBarWidget(title: 'Plot Screen'),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                CategoryTitle(title: AppStrings.recordsAndHistory),

                const SizedBox(height: 12),

                ListTileCardView(recordsAndHistory: recordsAndHistory,),

                const SizedBox(height: 20),

                CategoryTitle(title: 'অ্যাকাউন্ট'),
                ListTileCardView(recordsAndHistory: userAccount),

              ],
            ),
          ),
        ],
      ),
    );
  }
}