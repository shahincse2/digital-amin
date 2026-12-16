import 'package:digital_amin/app/app_strings.dart';
import 'package:digital_amin/shared/widgets/app_bar_widget.dart';
import 'package:digital_amin/shared/widgets/category_title.dart';
import 'package:digital_amin/shared/widgets/list_tile_card_view.dart';
import 'package:flutter/material.dart';

import '../../history/presentation/screens/measurement_history_screen.dart';
import '../../history/presentation/screens/wish_list_screen.dart';
import '../../settings/screens/settings_screen.dart';
import '../models/menu_item.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  void _open(BuildContext context, Widget screen) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final items = [
      MenuItem(
        leading: Icons.history,
        title: AppStrings.measurementHistory,
        onTap: () => _open(context, const MeasurementHistoryScreen()),
      ),
      MenuItem(
        leading: Icons.star_border_outlined,
        title: AppStrings.favorites,
        onTap: () => _open(context, const WishListScreen()),
      ),
    ];

    final settings = [
      MenuItem(
        leading: Icons.tune,
        title: AppStrings.unitSettings,
        onTap: () => _open(context, const SettingsScreen()),
      ),
    ];

    return Column(
      children: [
        const AppBarWidget(title: AppStrings.more, centerTitle: true),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const CategoryTitle(title: AppStrings.recordsAndHistory),
              const SizedBox(height: 8),
              ListTileCardView(recordsAndHistory: items),
              const SizedBox(height: 20),
              const CategoryTitle(title: AppStrings.settingsCategory),
              const SizedBox(height: 8),
              ListTileCardView(recordsAndHistory: settings),
            ],
          ),
        ),
      ],
    );
  }
}
