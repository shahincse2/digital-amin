import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/shared/presentation/providers/main_nav_providers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app/router/app_router.dart';
import 'features/presentation/screens/splash/splash_view_model.dart';

class DigitalAmin extends StatefulWidget {
  const DigitalAmin({super.key});

  @override
  State<DigitalAmin> createState() => _DigitalAminState();
}

class _DigitalAminState extends State<DigitalAmin> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SplashViewModel()),
        ChangeNotifierProvider(create: (_) => MainNavProvider()),
        // Add other providers here if needed
      ],
      child: MaterialApp.router(
        routerConfig: appRouter,
        debugShowCheckedModeBanner: false,
        title: 'Digital Amin',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor),
          useMaterial3: true,
        ),
      ),
    );
  }
}