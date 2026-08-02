import 'package:flutter/material.dart';

import '../../../../../shared/shared.dart';
import '../../../../shared/widgets/navigation/app_bottom_navigation_bar.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      appBar: AppAppBar(
        title: 'Land Calculator',
      ),

      body: Center(
        child: Text('Settings Page'),
      ),
    );
  }
}