import 'package:digital_amin/app/theme/theme.dart';
import 'package:digital_amin/features/home/presentation/providers/home_provider.dart';
import 'package:digital_amin/features/home/presentation/widgets/recent_records_section.dart';
import 'package:digital_amin/features/home/presentation/widgets/widgets.dart';
import 'package:digital_amin/shared/shared.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../shared/widgets/navigation/app_bottom_navigation_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeProvider>().loadDashboard();
    });
  }

  @override
  Widget build(BuildContext context) {

    final provider = context.watch<HomeProvider>();

    return AppScaffold(
      appBar: const AppAppBar(
        title: 'Digital Amin',
        showBackButton: false,
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomeHeader(
              userName: provider.userName,
              savedRecords: provider.savedRecords,
              appVersion: provider.appVersion,
            ),

            const SizedBox(height: AppSpacing.xxl),

            FeatureGrid(
              features: provider.features,
            ),

            const SizedBox(height: AppSpacing.xxl),

            const RecentRecordsSection(),
          ],
        ),
      ),
    );
  }
}