import 'package:digital_amin/features/home/presentation/providers/home_provider.dart';
import 'package:provider/provider.dart';

import '../../features/calculator/presentation/providers/calculator_provider.dart';
import '../../features/splash/presentation/providers/splash_provider.dart';

final appProviders = [
  ChangeNotifierProvider<SplashProvider>(
    create: (_) => SplashProvider(),
  ),

  ChangeNotifierProvider(
    create: (_) => HomeProvider(),
  ),

  ChangeNotifierProvider(
    create: (_) => CalculatorProvider(),
  ),
];