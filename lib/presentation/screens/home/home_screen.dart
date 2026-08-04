import 'package:digital_amin/shared/widgets/category_card_builder.dart';
import 'package:digital_amin/shared/widgets/list_card.dart';
import 'package:digital_amin/shared/widgets/list_card_view.dart';
import 'package:flutter/material.dart';

import '../../../shared/widgets/category_card.dart';
import '../../../shared/widgets/notification_mode.dart';
import '../../../shared/widgets/category_title.dart';
import '../../widgets/app_bar_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppBarWidget(),

              const SizedBox(height: 16),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    NotificationMode(theme: theme),

                    const SizedBox(height: 24),

                    CategoryTitle(
                      theme: Theme.of(context),
                      title: 'দ্রুত প্রকল্প',
                      seeAll: 'সব দেখুন',
                      onTap: () {},
                    ),

                    CategoryGridBuilder(),
                    const SizedBox(height: 28),

                    CategoryTitle(
                      theme: theme,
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

