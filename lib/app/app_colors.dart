import 'package:flutter/material.dart';

/// অ্যাপের সব রঙ এখানে। অন্য কোথাও `Colors.xyz` বা `Color(0x…)` লিখবেন না;
/// নতুন রঙ লাগলে এখানে নাম দিয়ে যোগ করুন।
///
/// লেখার রঙগুলো পটভূমির বিপরীতে ৪.৫:১ কনট্রাস্ট (WCAG AA) পায়, যাতে বড়
/// ফন্টে ও রোদে ফোনে পড়তে সুবিধা হয়।
abstract final class AppColors {
  // ---- ব্র্যান্ড ও পটভূমি ----
  static const Color primaryColor = Color(0xff3d5f55);
  static const Color cardColor = Color(0xffE8EFEF);
  static const Color surfaceSubtle = Color(0xFFFAFAFA);
  static const Color selectedCardColor = Color(0xFFDDF2F0);
  static const Color notificationModeColor = Color(0xffFFF6DC);

  // ---- লেখা ----
  static const Color blackColor = Color(0xDD000000); // ৮৭% কালো
  static const Color whiteColor = Color(0xFFFFFFFF);

  /// দ্বিতীয় স্তরের লেখা (লেবেল, ব্যাখ্যা)।
  static const Color textSecondary = Color(0xFF455A64);

  /// ইনপুটের hint লেখা।
  static const Color textHint = Color(0xFF5F6D73);

  /// প্রাইমারি রঙের উপর ম্লান লেখা/আইকন (নিচের নেভিগেশন ইত্যাদি)।
  static const Color onPrimaryMuted = Color(0xFFD0DDD9);

  // ---- সীমানা ও সাজ ----
  static const Color borderColor = Color(0xFFE0E0E0);

  /// ইনপুট ও বাটনের সীমানা (UI অংশের জন্য ৩:১ কনট্রাস্ট)।
  static const Color borderStrong = Color(0xFF8A8A8A);
  static const Color handleColor = Color(0xFFBDBDBD);
  static const Color emptyIconColor = Color(0xFFB0BEC5);

  // ---- অবস্থা ----
  static const Color errorColor = Color(0xffF44539);

  /// ত্রুটির লেখা (সাদা/হালকা পটভূমিতে পড়ার মতো গাঢ়)।
  static const Color errorTextColor = Color(0xFFB3261E);
  static const Color dangerBackground = Color(0xFFFBE9E7);

  static const Color positiveColor = Color(0xFF2E7D32);
  static const Color positiveBackground = Color(0xffc1efc5);

  static const Color successColor = Color(0xFF00796B);
  static const Color successBackground = Color(0xFFE5F5EF);

  static const Color warningColor = Color(0xFF8D4A00);
  static const Color warningBackground = Color(0xFFFFF4D6);

  /// গুরুত্ব দেওয়া (পছন্দের তারা, "যুক্ত" লেখা)।
  static const Color accentColor = Color(0xFFBF360C);

  /// স্ন্যাকবারের বাটনের লেখা (প্রাইমারি সবুজ পটভূমিতে ৪.৫:১-এর বেশি কনট্রাস্ট)।
  static const Color snackBarAction = Color(0xFFFFE082);

  static const Color noteBackground = Color(0xFFFFF8E1);
  static const Color noteBorder = Color(0xFFFFE082);
}
