import 'package:digital_amin/core/enums/splash_destination.dart';
import 'package:digital_amin/core/providers/providers.dart';

class SplashProvider extends BaseProvider {

  final bool _isLoading = true;

  @override
  bool get isLoading => _isLoading;

  Future<SplashDestination> initialize() async {
    try {
      setLoading(true);

      await Future.delayed(
        const Duration(seconds: 2),
      );

      // TODO:
      // Load Settings

      // TODO:
      // Initialize Local Database

      // TODO:
      // Initialize SharedPreferences

      // TODO:
      // Initialize Supabase

      // TODO:
      // Check Authentication

      return SplashDestination.home;

    } catch (_) {

      return SplashDestination.maintenance;

    } finally {
      setLoading(false);
    }
  }

}