import 'package:go_router/go_router.dart';

import 'routes.dart';

abstract final class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    debugLogDiagnostics: true,

    initialLocation: '/',

    routes: [
      ...homeRoutes,

      // পরে যুক্ত হবে
      // ...calculatorRoutes,
      // ...converterRoutes,
      // ...savedRecordRoutes,
      // ...searchRoutes,
      // ...settingsRoutes,
    ],
  );
}