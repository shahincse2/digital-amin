import 'dart:async';

import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/shared/widgets/app_bar_widget.dart';
import 'package:digital_amin/shared/widgets/category_title.dart';
import 'package:digital_amin/shared/widgets/list_tile_card_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../about/screens/about_screen.dart';
import '../../amin_profile/screens/amin_profile_screen.dart';
import '../../backup/utils/backup_menu_actions.dart';
import '../../calc_guide/screens/calc_guide_screen.dart';
import '../../partition/screens/partition_screen.dart';
import '../../history/presentation/screens/measurement_history_screen.dart';
import '../../history/presentation/screens/wish_list_screen.dart';
import '../../onboarding/screens/onboarding_screen.dart';
import '../../settings/screens/settings_screen.dart';
import '../models/menu_item.dart';

class MoreScreen extends ConsumerStatefulWidget {
  const MoreScreen({super.key});

  @override
  ConsumerState<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends ConsumerState<MoreScreen> {
  bool _busy = false;

  Future<void> _run(Future<void> Function() job) async {
    if (_busy) return;
    _busy = true;
    try {
      await job();
    } finally {
      _busy = false;
    }
  }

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
        leading: Icons.call_split,
        title: context.l10n.partitionTitle,
        onTap: () => _open(context, const PartitionScreen()),
      ),
      MenuItem(
        leading: Icons.menu_book_outlined,
        title: context.l10n.guideTitle,
        onTap: () => _open(context, const CalcGuideScreen()),
      ),
      MenuItem(
        leading: Icons.star_border_outlined,
        title: context.l10n.favorites,
        onTap: () => _open(context, const WishListScreen()),
      ),
    ];

    final settings = [
      MenuItem(
        leading: Icons.badge_outlined,
        title: context.l10n.aminProfileMenu,
        onTap: () => _open(context, const AminProfileScreen()),
      ),
      MenuItem(
        leading: Icons.tune,
        title: context.l10n.settingsTitle,
        onTap: () => _open(context, const SettingsScreen()),
      ),
      MenuItem(
        leading: Icons.cloud_upload_outlined,
        title: context.l10n.backupMenu,
        onTap: () => unawaited(_run(() => createBackup(context, ref))),
      ),
      MenuItem(
        leading: Icons.cloud_download_outlined,
        title: context.l10n.restoreMenu,
        onTap: () => unawaited(_run(() => restoreBackup(context, ref))),
      ),
      MenuItem(
        leading: Icons.help_outline,
        title: context.l10n.onboardingMenu,
        onTap: () =>
            _open(context, OnboardingScreen(onDone: Navigator.of(context).pop)),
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
