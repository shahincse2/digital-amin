import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../features/splash/presentation/pages/splash_page.dart';
import '../route_names.dart';
import '../route_paths.dart';

final List<RouteBase> homeRoutes = [
  GoRoute(
    path: RoutePaths.splash,
    name: RouteNames.splash,
    builder: (context, state) => const SplashPage(),
  ),

  GoRoute(
    path: RoutePaths.home,
    name: RouteNames.home,
    builder: (context, state) {
      return const Scaffold(
        body: Center(
          child: Text('Home Page'),
        ),
      );
    },
  ),
];