import 'package:digital_amin/app/theme/tokens/app_spacing.dart';
import 'package:flutter/material.dart';

import '../../../../../shared/shared.dart';
import '../widgets/widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      appBar: AppAppBar(title: 'Digital Amin', showBackButton: false),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomeHeader(),

            SizedBox(height: AppSpacing.sectionGap),

            FeatureGrid(),

            SizedBox(height: AppSpacing.sectionGap),

            RecentRecords(),
          ],
        ),
      ),
    );
  }
}
