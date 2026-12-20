import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// অ্যাপের বর্তমান সংস্করণ (যেমন `1.0.0`), `pubspec.yaml`-এর `version` থেকে।
///
/// পড়া না গেলে (যেমন টেস্টে) খালি লেখা দেয়, যাতে স্ক্রিন না ভাঙে।
final appVersionProvider = FutureProvider<String>((ref) async {
  try {
    final info = await PackageInfo.fromPlatform();
    return info.version;
  } on Object {
    return '';
  }
});
