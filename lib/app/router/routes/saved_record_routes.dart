import 'package:go_router/go_router.dart';

import '../../../features/records/presentation/pages/records_page.dart';
import '../route_names.dart';
import '../route_paths.dart';

final List<RouteBase> savedRecordRoutes = [
  GoRoute(
    path: RoutePaths.savedRecords,
    name: RouteNames.savedRecords,
    builder: (context, state) => const RecordsPage(),
  ),
];