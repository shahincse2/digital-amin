import 'package:flutter/material.dart';

import '../../../../../shared/shared.dart';
import '../../../../shared/widgets/navigation/app_bottom_navigation_bar.dart';

class RecordsPage extends StatelessWidget {
  const RecordsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      appBar: AppAppBar(
        title: 'Land Calculator',
      ),

      body: Center(
        child: Text('Save Records Page'),
      ),
    );
  }
}