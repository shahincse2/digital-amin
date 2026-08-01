import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../app/router/route_names.dart';
import '../../../../../app/theme/theme.dart';
import '../../../../../core/core.dart';
import '../providers/splash_provider.dart';
import '../widgets/splash_footer.dart';
import '../widgets/splash_loading_indicator.dart';
import '../widgets/splash_logo.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({
    super.key,
  });

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initialize();
    });
  }

  Future<void> _initialize() async {
    final provider = context.read<SplashProvider>();

    final destination = await provider.initialize();

    if (!mounted) return;

    switch (destination) {
      case SplashDestination.home:
        context.goNamedTo(RouteNames.home);
        break;

      case SplashDestination.login:
      // TODO: Navigate to Login
        context.goNamedTo(RouteNames.home);
        break;

      case SplashDestination.onboarding:
      // TODO: Navigate to Onboarding
        context.goNamedTo(RouteNames.home);
        break;

      case SplashDestination.forceUpdate:
      // TODO: Navigate to Force Update
        context.goNamedTo(RouteNames.home);
        break;

      case SplashDestination.maintenance:
      // TODO: Navigate to Maintenance
        context.goNamedTo(RouteNames.home);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppInsets.screen,
          child: Column(
            children: [
              const Spacer(),

              const SplashLogo(),

              const SizedBox(
                height: AppSpacing.xxxl,
              ),

              const SplashLoadingIndicator(),

              const Spacer(),

              const SplashFooter(),
            ],
          ),
        ),
      ),
    );
  }
}