import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// ব্যাকআপ ফাইল বেছে নিয়ে তার লেখা পড়ে।
///
/// ইন্টারফেস আলাদা, যাতে টেস্টে আসল ফাইল-বাছাই না খুলে নকল বসানো যায়।
abstract interface class BackupFilePicker {
  /// বেছে নেওয়া ফাইলের লেখা দেয়; কিছু না বাছলে `null`।
  ///
  /// ফাইল পড়া না গেলে [FormatException] ছোড়ে।
  Future<String?> pickText();
}

/// অ্যান্ড্রয়েডের নিজস্ব "ফাইল বেছে নিন" তালিকা (My Files সহ) খোলে।
class SystemBackupFilePicker implements BackupFilePicker {
  const SystemBackupFilePicker();

  static const _channel = MethodChannel('digital_amin/pick_file');

  @override
  Future<String?> pickText() async {
    try {
      return await _channel.invokeMethod<String>('pickText', {
        'title': 'ফাইল বেছে নিন',
      });
    } on PlatformException catch (error) {
      throw FormatException(error.message ?? 'Could not read the file');
    }
  }
}

final backupFilePickerProvider = Provider<BackupFilePicker>(
  (ref) => const SystemBackupFilePicker(),
);
