import 'package:bangla_pdf/bangla_pdf.dart' show BanglaPdf;
import 'package:bangla_pdf/widgets.dart' as pw;
import 'package:digital_amin/core/errors/app_error_logger.dart';
import 'package:flutter/services.dart';

/// PDF-এর বাংলা ফন্ট ঠিক করে।
///
/// প্যাকেজের নিজের Kalpurush ফন্টে "অ্যা" ভেঙে যায়। তাই অ্যাপে যে NotoSansBengali
/// ফন্ট আছে, সেটি খুঁজে PDF-এও ব্যবহার করা হয়। ফন্ট না পেলে আগের ফন্টেই চলে।
abstract final class PlotPdfFont {
  static bool _configured = false;

  /// প্রতিবার PDF বানানোর আগে ডাকলে চলে; ফন্ট একবারই লোড হয়।
  static Future<void> ensureConfigured() async {
    if (_configured) return;
    try {
      final path = await _findFontAsset();
      if (path == null) return;

      final data = await rootBundle.load(path);
      BanglaPdf.configure(defaultFont: pw.Font.ttf(data));
      _configured = true;
    } on Object catch (error, stack) {
      logAppError(error, stack);
    }
  }

  /// pubspec-এ নিবন্ধিত NotoSansBengali ফাইলের পথ; Regular পেলে সেটাই।
  static Future<String?> _findFontAsset() async {
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    final fonts = manifest
        .listAssets()
        .where(
          (path) =>
              path.toLowerCase().contains('notosansbengali') &&
              path.toLowerCase().endsWith('.ttf'),
        )
        .toList();
    if (fonts.isEmpty) return null;

    for (final path in fonts) {
      if (path.toLowerCase().contains('regular')) return path;
    }
    return fonts.first;
  }
}
