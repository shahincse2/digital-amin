import 'package:go_router/go_router.dart';

import '../../../features/converter/presentation/pages/converter_page.dart';
import '../route_names.dart';
import '../route_paths.dart';

final List<RouteBase> converterRoutes = [
  GoRoute(
    path: RoutePaths.converter,
    name: RouteNames.converter,
    builder: (context, state) => const ConverterPage(),
  ),
];