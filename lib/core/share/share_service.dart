import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

/// অন্য অ্যাপে (হোয়াটসঅ্যাপ, মেসেজ ইত্যাদি) লেখা পাঠানোর কাজ।
///
/// ইন্টারফেস আলাদা রাখা হয়েছে, যাতে টেস্টে আসল শেয়ার-শিট না খুলে
/// `shareServiceProvider.overrideWithValue(...)` দিয়ে নকল বসানো যায়।
abstract interface class ShareService {
  /// [text] শেয়ার-শিটে খোলে। ব্যর্থ হলে exception ছোড়ে।
  Future<void> shareText(String text);

  /// [content] দিয়ে [fileName] নামে একটি ফাইল বানিয়ে শেয়ার-শিটে খোলে।
  Future<void> shareFile({
    required String fileName,
    required String content,
    required String text,
  });

  /// [bytes] দিয়ে [fileName] নামে একটি PDF বানিয়ে শেয়ার-শিটে খোলে।
  Future<void> sharePdf({
    required String fileName,
    required Uint8List bytes,
    required String text,
  });
}

/// `share_plus` দিয়ে আসল শেয়ার।
class SharePlusShareService implements ShareService {
  const SharePlusShareService();

  /// ডেস্কটপে (বিশেষ করে উইন্ডোজের হোয়াটসঅ্যাপ) লেখা ও ফাইল একসঙ্গে দিলে শুধু লেখা যায়, ফাইল
  /// যায় না। তাই ডেস্কটপে ফাইলের সঙ্গে লেখা দেওয়া হয় না। ফোনে আগের মতোই লেখা যায়।
  String? _textWithFile(String text) =>
      Platform.isWindows || Platform.isMacOS || Platform.isLinux ? null : text;

  @override
  Future<void> shareText(String text) async {
    await SharePlus.instance.share(ShareParams(text: text));
  }

  @override
  Future<void> shareFile({
    required String fileName,
    required String content,
    required String text,
  }) async {
    final directory = await Directory.systemTemp.createTemp('digital_amin');
    final file = File('${directory.path}/$fileName');
    await file.writeAsString(content);
    await SharePlus.instance.share(
      ShareParams(
        text: _textWithFile(text),
        files: [XFile(file.path, mimeType: 'application/json')],
      ),
    );
  }

  @override
  Future<void> sharePdf({
    required String fileName,
    required Uint8List bytes,
    required String text,
  }) async {
    final directory = await Directory.systemTemp.createTemp('digital_amin');
    final file = File('${directory.path}/$fileName');
    await file.writeAsBytes(bytes);
    await SharePlus.instance.share(
      ShareParams(
        text: _textWithFile(text),
        files: [XFile(file.path, mimeType: 'application/pdf')],
      ),
    );
  }
}

final shareServiceProvider = Provider<ShareService>(
  (ref) => const SharePlusShareService(),
);
