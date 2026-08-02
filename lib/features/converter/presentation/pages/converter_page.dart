import 'package:flutter/material.dart';

import '../../../../../shared/shared.dart';
import '../../../../shared/widgets/navigation/app_bottom_navigation_bar.dart';

class ConverterPage extends StatelessWidget {
  const ConverterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      appBar: AppAppBar(
        title: 'Land Calculator',
      ),

      body: Center(
        child: Text('Converter Page'),
      ),
    );
  }
}