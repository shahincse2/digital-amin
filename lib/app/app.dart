import 'package:flutter/material.dart';

import 'theme/theme.dart';
import 'router/app_router.dart';

class DigitalAminApp extends StatelessWidget {
  const DigitalAminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,

      title: 'Digital Amin',

      theme: AppTheme.light,

      routerConfig: AppRouter.router,
    );
  }
}