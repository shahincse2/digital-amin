import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/errors/app_error_logger.dart';
import 'core/errors/error_handling.dart';
import 'core/storage/preferences_provider.dart';
import 'digital_amin.dart';
import 'shared/widgets/startup_error_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  installErrorHandlers();
  await _start();
}

/// অ্যাপ চালু করে। স্টোরেজ না খুললে "আবার চেষ্টা করুন" পাতা দেখায়।
Future<void> _start() async {
  final SharedPreferences preferences;
  try {
    // সেভ করা প্লট ও ইতিহাস পড়ার জন্য ফোনের স্টোরেজ আগেই খুলে রাখা হয়।
    preferences = await SharedPreferences.getInstance();
  } on Exception catch (error, stack) {
    logAppError(error, stack);
    runApp(StartupErrorApp(onRetry: () => unawaited(_start())));
    return;
  }

  runApp(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
      child: const DigitalAmin(),
    ),
  );
}
