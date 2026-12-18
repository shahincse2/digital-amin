import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/shared/widgets/app_bar_widget.dart';
import 'package:digital_amin/shared/widgets/category_title.dart';
import 'package:digital_amin/shared/widgets/list_tile_card_view.dart';
import 'package:flutter/material.dart';

import '../../about/screens/about_screen.dart';
import '../../backup/screens/backup_screen.dart';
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
        title: context.l10n.measurementHistory,
        onTap: () => _open(context, const MeasurementHistoryScreen()),
      ),
      MenuItem(
        leading: Icons.star_border_outlined,
        title: context.l10n.favorites,
        onTap: () => _open(context, const WishListScreen()),
      ),
    ];

    final settings = [
      MenuItem(
        leading: Icons.tune,
        title: context.l10n.settingsTitle,
        onTap: () => _open(context, const SettingsScreen()),
      ),
      MenuItem(
        leading: Icons.backup_outlined,
        title: context.l10n.backupTitle,
        onTap: () => _open(context, const BackupScreen()),
      ),
      MenuItem(
        leading: Icons.info_outline,
        title: context.l10n.aboutTitle,
        onTap: () => _open(context, const AboutScreen()),
      ),
    ];

    return Column(
      children: [
        AppBarWidget(title: context.l10n.more, centerTitle: true),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              CategoryTitle(title: context.l10n.recordsAndHistory),
              const SizedBox(height: 8),
              ListTileCardView(recordsAndHistory: items),
              const SizedBox(height: 20),
              CategoryTitle(title: context.l10n.settingsCategory),
              const SizedBox(height: 8),
              ListTileCardView(recordsAndHistory: settings),
            ],
          ),
        ),
      ],
    );
  }
}
