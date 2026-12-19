import 'package:flutter/material.dart';

/// অ্যাপের সব ছোট বার্তা (স্ন্যাকবার) এখান দিয়েই দেখানো হয়।
///
/// রং ও আকৃতি আসে থিম থেকে (`AppTheme`)। এখানে দুটো জিনিস নিশ্চিত করা হয়:
/// - বার্তা নিজে থেকে সরে যায়। Flutter-এ বাটন (action) থাকলে স্ন্যাকবার ডিফল্টে
///   সরে না, তাই `persist: false` দেওয়া আছে।
/// - একটার জায়গায় আরেকটা এলে আগেরটা সরে যায়।
class AppSnackBar {
  const AppSnackBar._();

  /// সাধারণ বার্তা সময় দেখানোর জন্য [duration]; বাটন থাকলে একটু বেশি সময় লাগে বলে
  /// ডিফল্ট দীর্ঘ।
  static void show(
    BuildContext context,
    String message, {
    String? actionLabel,
    VoidCallback? onAction,
    Duration? duration,
  }) {
    showOn(
      ScaffoldMessenger.of(context),
      message,
      actionLabel: actionLabel,
      onAction: onAction,
      duration: duration,
    );
  }

  /// পাতা বন্ধ করার পর বার্তা দেখাতে (আগে `ScaffoldMessenger.of(context)` রেখে)।
  static void showOn(
    ScaffoldMessengerState messenger,
    String message, {
    String? actionLabel,
    VoidCallback? onAction,
    Duration? duration,
  }) {
    final hasAction = actionLabel != null && onAction != null;

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          persist: false,
          duration: duration ?? Duration(seconds: hasAction ? 8 : 3),
          action: hasAction
              ? SnackBarAction(label: actionLabel, onPressed: onAction)
              : null,
        ),
      );
  }
}
