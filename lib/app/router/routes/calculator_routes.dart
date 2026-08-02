import 'package:go_router/go_router.dart';

import '../../../features/calculator/calculator.dart';
import '../route_names.dart';
import '../route_paths.dart';

final List<RouteBase> calculatorRoutes = [
  GoRoute(
    path: RoutePaths.calculator,
    name: RouteNames.calculator,
    builder: (context, state) => const CalculatorPage(),
  ),
];