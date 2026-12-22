import 'package:flutter/foundation.dart';

/// অপ্রত্যাশিত ত্রুটি লগে লেখে (Android-এ `adb logcat`, ডিবাগে কনসোল)।
///
/// অ্যাপ অফলাইন; ত্রুটির কোনো তথ্য ইন্টারনেটে পাঠানো হয় না।
void logAppError(Object error, StackTrace? stack) {
  debugPrint('Digital Amin error: $error');
  if (stack != null) debugPrint('$stack');
}
