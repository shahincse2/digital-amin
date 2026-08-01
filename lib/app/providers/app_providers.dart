import 'package:provider/provider.dart';

import '../../features/splash/presentation/providers/splash_provider.dart';

final appProviders = [
  ChangeNotifierProvider<SplashProvider>(
    create: (_) => SplashProvider(),
  ),
];