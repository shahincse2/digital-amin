import 'package:digital_amin/app/router/app_shell.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/calculator/presentation/pages/calculator_page.dart';
import '../../features/converter/presentation/pages/converter_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/records/presentation/pages/records_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import 'route_names.dart';
import 'route_paths.dart';

abstract final class AppRouter {
  AppRouter._();

  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: RoutePaths.splash,

    routes: [

      GoRoute(
        path: RoutePaths.splash,
        name: RouteNames.splash,
        builder: (context, state) => const SplashPage(),
      ),

      StatefulShellRoute.indexedStack(

        builder: (context, state, navigationShell) {
          return AppShell(
            navigationShell: navigationShell,
          );
        },

        branches: [

          StatefulShellBranch(
            navigatorKey: _shellNavigatorKey,
            routes: [

              GoRoute(
                path: RoutePaths.home,
                name: RouteNames.home,
                builder: (context, state) => const HomePage(),
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [

              GoRoute(
                path: RoutePaths.calculator,
                name: RouteNames.calculator,
                builder: (context, state) => const CalculatorPage(),
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [

              GoRoute(
                path: RoutePaths.converter,
                name: RouteNames.converter,
                builder: (context, state) => const ConverterPage(),
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [

              GoRoute(
                path: RoutePaths.savedRecords,
                name: RouteNames.savedRecords,
                builder: (context, state) => const RecordsPage(),
              ),
            ],
          ),

          StatefulShellBranch(
            routes: [

              GoRoute(
                path: RoutePaths.settings,
                name: RouteNames.settings,
                builder: (context, state) => const SettingsPage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}