import 'package:digital_amin/app/providers/app_providers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'router/app_router.dart';
import 'theme/theme.dart';

class DigitalAminApp extends StatelessWidget {
  const DigitalAminApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: appProviders,
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,

        title: 'Digital Amin',

        theme: AppTheme.light,

        routerConfig: AppRouter.router,
      ),
    );
  }
}