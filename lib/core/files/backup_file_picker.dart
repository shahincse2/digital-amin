import 'dart:convert';

import 'package:file_picker/file_picker.dart';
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

/// `file_picker` দিয়ে আসল ফাইল-বাছাই।
class FilePickerBackupFilePicker implements BackupFilePicker {
  const FilePickerBackupFilePicker();

  @override
  Future<String?> pickText() async {
    final file = await FilePicker.pickFile();
    if (file == null) return null;
    return utf8.decode(await file.readAsBytes());
  }
}

final backupFilePickerProvider = Provider<BackupFilePicker>(
  (ref) => const FilePickerBackupFilePicker(),
);
