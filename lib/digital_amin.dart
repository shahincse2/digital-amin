import 'package:flutter/material.dart';

import 'app/app_strings.dart';
import 'app/app_theme.dart';
import 'app/router/app_router.dart';

class DigitalAmin extends StatelessWidget {
  const DigitalAmin({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
      title: AppStrings.appName,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
    );
  }
}
