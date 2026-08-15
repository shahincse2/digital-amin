import 'package:digital_amin/app/app_strings.dart';
import 'package:digital_amin/shared/widgets/category_card_builder.dart';
import 'package:digital_amin/shared/widgets/models/notification_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_icons.dart';
import '../../../../app/app_scaffold.dart';
import '../../../../shared/widgets/category_title.dart';
import '../../../../shared/widgets/notification_mode.dart';
import '../../../../shared/widgets/app_bar_widget.dart';
import '../history/presentation/providers/measurement_history_provider.dart';
import '../history/presentation/widgets/measurement_history_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final historyProvider = context.watch<MeasurementHistoryProvider>();

    final recentHistory = historyProvider.recentHistory;

    return SafeArea(
      child: AppScaffold(
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppBarWidget(
                leadingIcon: Icons.menu_outlined,
                onLeadingPressed: () {
                  //TODO: Drawer Open For Another Settings
                },
                title: AppStrings.appName,
                userName: AppStrings.userName,
                centerTitle: true,

                actionIcon: Icons.notification_add_outlined,
                onActionPressed: () {
                  //TODO: Notification Open
                },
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

                    if (historyProvider.isLoading)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: CircularProgressIndicator(),
                        ),
                      )
                    else if (recentHistory.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Center(
                          child: Text(
                            'কোনো সাম্প্রতিক হিসাব নেই',
                            style: TextStyle(color: Colors.blueGrey),
                          ),
                        ),
                      )
                    else
                      ...recentHistory.map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: MeasurementHistoryCard(
                            item: item,
                            onTap: () {
                              // TODO: History Details
                            },
                            onFavoriteTap: () {
                              historyProvider.toggleFavorite(item.id);
                            },
                          ),
                        ),
                      ),

                    const SizedBox(height: 28),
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
