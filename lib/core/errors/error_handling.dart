import 'package:digital_amin/core/errors/app_error_logger.dart';
import 'package:digital_amin/shared/widgets/friendly_error_widget.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// `main()`-এর একদম শুরুতে ডাকা হয়; যেকোনো ত্রুটি যেন লগে যায় এবং
/// ইউজার সাদা/ধূসর স্ক্রিনের বদলে সহজ বার্তা দেখে।
void installErrorHandlers() {
  // Flutter framework-এর ভেতরের এরর (যেমন build-এ exception)।
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    logAppError(details.exception, details.stack);
  };

  // Framework-এর বাইরের এরর (যেমন async কোডের exception)।
  PlatformDispatcher.instance.onError = (error, stack) {
    logAppError(error, stack);
    return true;
  };

  // ডিবাগে ডেভেলপারের লাল স্ক্রিন থাকে; রিলিজে ইউজার সহজ বার্তা দেখে।
  final developerBuilder = ErrorWidget.builder;
  ErrorWidget.builder = (details) =>
      kReleaseMode ? const FriendlyErrorWidget() : developerBuilder(details);
}
