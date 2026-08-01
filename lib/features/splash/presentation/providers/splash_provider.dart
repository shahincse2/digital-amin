import 'package:digital_amin/core/providers/providers.dart';

class SplashProvider extends BaseProvider {

  bool _isLoading = true;

  bool get isLoading => _isLoading;

  Future<void> initialize() async {
    try {
      setLoading(true);

      await Future.delayed(
        const Duration(seconds: 2),
      );

      // TODO: Initialize App

    } catch (e) {
      setError(
        e.toString(),
      );
    } finally {
      setLoading(false);
    }
  }

}