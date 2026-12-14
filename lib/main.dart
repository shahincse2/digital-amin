import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/storage/preferences_provider.dart';
import 'digital_amin.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Flutter framework-এর ভেতরের এরর (যেমন build-এ exception)।
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    // TODO(step-10): এখানে crash-report সার্ভিস যুক্ত হবে।
  };

  // Framework-এর বাইরের এরর (যেমন async কোডের exception)।
  PlatformDispatcher.instance.onError = (error, stack) {
    debugPrint('Unhandled error: $error\n$stack');
    return true;
  };

  // সেভ করা প্লট ও ইতিহাস পড়ার জন্য ফোনের স্টোরেজ আগেই খুলে রাখা হয়।
  final preferences = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
      child: const DigitalAmin(),
    ),
  );
}
