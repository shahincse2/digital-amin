import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/presentation/screens/onboarding/screens/onboarding_screen.dart';
import '../../features/presentation/screens/splash/splash_screen.dart';
import '../../shared/presentation/screens/main_bottom_nav_bar.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: navigatorKey,
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      name: 'splash',
      pageBuilder: (context, state) =>
          const NoTransitionPage(child: SplashScreen()),
    ),
    GoRoute(
      path: '/onboarding',
      name: 'onboarding',
      pageBuilder: (context, state) =>
          const NoTransitionPage(child: FirstRunOnboarding()),
    ),
    GoRoute(
      path: '/main-bottom-nav-bar',
      name: 'main-bottom-nav-bar',
      pageBuilder: (context, state) =>
          const NoTransitionPage(child: MainBottomNavBar()),
    ),
  ],
);
