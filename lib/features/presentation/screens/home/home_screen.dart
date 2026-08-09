import 'package:digital_amin/app/app_strings.dart';
import 'package:digital_amin/shared/widgets/category_card_builder.dart';
import 'package:digital_amin/shared/widgets/list_card_view.dart';
import 'package:digital_amin/shared/widgets/models/notification_item.dart';
import 'package:flutter/material.dart';

import '../../../../app/app_icons.dart';
import '../../../../app/app_scaffold.dart';
import '../../../../shared/widgets/category_title.dart';
import '../../../../shared/widgets/notification_mode.dart';
import '../../../../shared/widgets/app_bar_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: AppScaffold(
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppBarWidget(
                title: AppStrings.appName,
                userName: AppStrings.userName,
                icon: AppIcons.notificationIcon,
              ),

              const SizedBox(height: 16),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    NotificationCard(
                      notification: NotificationItem(
                        icon: Icons.cloud_off_outlined,
                        mode: 'Offline Mode',
                        title: "Coming Soon",
                        isOnline: false,
                      ),
                    ),

                    const SizedBox(height: 24),

                    CategoryTitle(
                      title: 'দ্রুত প্রকল্প',
                      seeAll: 'সব দেখুন',
                      onTap: () {},
                    ),

                    CategoryGridBuilder(),
                    const SizedBox(height: 28),

                    CategoryTitle(
                      title: 'সাম্প্রতিক হিসাব',
                      seeAll: 'সব দেখুন',
                      onTap: () {},
                    ),
                    const SizedBox(height: 12),

                    ListCardView(),

                    const SizedBox(height: 28),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
