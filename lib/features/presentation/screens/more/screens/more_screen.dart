import 'package:digital_amin/shared/widgets/category_title.dart';
import 'package:flutter/material.dart';

import '../../../../../app/app_strings.dart';
import '../../../../../shared/widgets/app_bar_widget.dart';
import '../../../../../shared/widgets/list_tile_card_view.dart';
import '../../history/presentation/screens/measurement_history_screen.dart';
import '../../history/presentation/screens/wish_list_screen.dart';
import '../models/menu_item.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final recordsAndHistory = [
      MenuItem(
        leading: Icons.history,
        title: 'Measurement History',
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) =>
              const MeasurementHistoryScreen(),
            ),
          );
        },
      ),

      MenuItem(
        leading: Icons.star_border_outlined,
        title: 'Wish List',
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const WishListScreen(),
            ),
          );
        },
      ),

      MenuItem(
        leading: Icons.compare_arrows_outlined,
        title: 'Compare More',
        onTap: () {},
      ),
    ];

    final userAccount = [
      MenuItem(
        leading: Icons.perm_identity_outlined,
        title: 'Profile',
        onTap: () {},
      ),

      MenuItem(
        leading: Icons.settings_outlined,
        title: 'Settings',
        onTap: () {},
      ),
    ];

    return Center(
      child: Column(
        children: [
          const AppBarWidget(
            title: 'More Screen',
            centerTitle: true,
          ),

          const SizedBox(height: 16),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                CategoryTitle(
                  title:
                  AppStrings.recordsAndHistory,
                ),

                const SizedBox(height: 4),

                ListTileCardView(
                  recordsAndHistory:
                  recordsAndHistory,
                ),

                const SizedBox(height: 20),

                const CategoryTitle(
                  title: 'অ্যাকাউন্ট',
                ),

                const SizedBox(height: 4),

                ListTileCardView(
                  recordsAndHistory:
                  userAccount,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}