import 'package:go_router/go_router.dart';

import '../../../features/settings/presentation/pages/settings_page.dart';
import '../route_names.dart';
import '../route_paths.dart';

final List<RouteBase> settingsRoutes = [
  GoRoute(
    path: RoutePaths.settings,
    name: RouteNames.settings,
    builder: (context, state) => const SettingsPage(),
  ),
];