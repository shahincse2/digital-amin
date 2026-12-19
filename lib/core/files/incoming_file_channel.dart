import 'package:flutter/services.dart';

/// অন্য অ্যাপ (হোয়াটসঅ্যাপ, ফাইল ম্যানেজার, ড্রাইভ) থেকে "Open with Digital Amin"
/// করে পাঠানো ফাইলের লেখা নেওয়ার চ্যানেল। Android-এর `MainActivity.kt`-এর সাথে মেলে।
abstract final class IncomingFileChannel {
  static const _channel = MethodChannel('digital_amin/incoming_file');

  /// অ্যাপ বন্ধ থাকা অবস্থায় ফাইল দিয়ে খোলা হলে সেই লেখা (একবারই পাওয়া যায়)।
  static Future<String?> takeInitial() async {
    try {
      return await _channel.invokeMethod<String>('takeInitial');
    } on MissingPluginException {
      return null; // নেটিভ অংশ নেই (যেমন টেস্ট বা অন্য প্ল্যাটফর্ম)।
    } on PlatformException {
      return null;
    }
  }

  /// অ্যাপ খোলা থাকা অবস্থায় নতুন ফাইল এলে [onText] ডাকে।
  static void listen(void Function(String text) onText) {
    _channel.setMethodCallHandler((call) async {
      final arguments = call.arguments;
      if (call.method == 'incomingFile' && arguments is String) {
        onText(arguments);
      }
    });
  }

  static void stopListening() => _channel.setMethodCallHandler(null);
}
