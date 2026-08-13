import 'package:digital_amin/shared/presentation/providers/main_nav_providers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app/app_theme.dart';
import 'app/router/app_router.dart';
import 'features/presentation/screens/converter/providers/unit_converter_provider.dart';
import 'features/presentation/screens/history/data/repositories/measurement_history_repository_impl.dart';
import 'features/presentation/screens/history/presentation/providers/measurement_history_provider.dart';
import 'features/presentation/screens/plot/data/repositories/plot_repository_impl.dart';
import 'features/presentation/screens/plot/presentation/providers/plot_provider.dart';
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
        ChangeNotifierProvider(
          create: (_) => SplashViewModel(),
        ),

        ChangeNotifierProvider(
          create: (_) => MainNavProvider(),
        ),

        ChangeNotifierProvider(
          create: (_) => UnitConverterProvider(),
        ),

        // =========================================
        // Measurement History
        // =========================================

        ChangeNotifierProvider(
          create: (_) => MeasurementHistoryProvider(
            repository: MeasurementHistoryRepositoryImpl(),
          )..loadHistory(),
        ),

        ChangeNotifierProvider(
          create: (_) =>
          PlotProvider(
            repository: PlotRepositoryImpl(),
          )
            ..loadPlots(),
        ),
      ],
      child: MaterialApp.router(
        routerConfig: appRouter,
        debugShowCheckedModeBanner: false,
        title: 'Digital Amin',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.light,
      ),
    );
  }
}