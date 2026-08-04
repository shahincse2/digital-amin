import 'package:flutter/material.dart';

class SplashViewModel extends ChangeNotifier {
  bool _isInitialized = false;
  bool get isInitialized => _isInitialized;

  // Simulate initialization (e.g., loading assets, checking auth)
  Future<void> initialize() async {
    // Simulate a network/database delay
    await Future.delayed(const Duration(seconds: 3));
    _isInitialized = true;
    notifyListeners();
  }
}