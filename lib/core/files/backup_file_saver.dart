import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// ব্যাকআপ ফাইল ফোনের ডাউনলোড ফোল্ডারে (`Download/Digital Amin`) সেভ করে।
///
/// ইন্টারফেস আলাদা, যাতে টেস্টে নকল বসানো যায়।
abstract interface class BackupFileSaver {
  /// সেভ হলে ফাইলের জায়গা (যেমন `Download/Digital Amin/x.json`) দেয়। না পারলে [Exception] ছোড়ে।
  Future<String> saveText({required String fileName, required String content});
}

/// অ্যান্ড্রয়েডের MediaStore দিয়ে সরাসরি সেভ করে; কোনো পাতা খোলে না, অনুমতিও লাগে না (Android 10+)।
class SystemBackupFileSaver implements BackupFileSaver {
  const SystemBackupFileSaver();

  static const _channel = MethodChannel('digital_amin/pick_file');

  @override
  Future<String> saveText({
    required String fileName,
    required String content,
  }) async {
    final path = await _channel.invokeMethod<String>('saveText', {
      'fileName': fileName,
      'text': content,
    });
    if (path == null) throw const FormatException('Could not save the file');
    return path;
  }
}

final backupFileSaverProvider = Provider<BackupFileSaver>(
  (ref) => const SystemBackupFileSaver(),
);
