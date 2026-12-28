import 'package:bangla_pdf_fixer/bangla_pdf_fixer.dart';
import 'package:flutter/services.dart';

/// PDF-এর বাংলা ফন্ট লোড করে।
///
/// অ্যাপে যে NotoSansBengali (Regular) ফন্ট আছে সেটিই PDF-এ ব্যবহার হয়; পথ
/// `pubspec.yaml` থেকে নিজে খুঁজে নেওয়া হয়। একবার লোড হলে ক্যাশে থাকে।
abstract final class PlotPdfFont {
  static Future<ShapedFont> load() async {
    final path = await _findFontAsset();
    return BanglaFontManager.instance.loadAsset(
      path,
      name: 'Noto Sans Bengali Regular',
    );
  }

  /// মোটা (Bold) ফন্ট; পাওয়া না গেলে সাধারণ ফন্টই ফেরত দেয়।
  static Future<ShapedFont> loadBold() async {
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    for (final path in manifest.listAssets()) {
      final lower = path.toLowerCase();
      final isBold =
          lower.contains('notosansbengali') &&
          lower.endsWith('.ttf') &&
          lower.contains('bold') &&
          !lower.contains('semi') &&
          !lower.contains('extra') &&
          !lower.contains('condensed');
      if (isBold) {
        return BanglaFontManager.instance.loadAsset(
          path,
          name: 'Noto Sans Bengali Bold',
        );
      }
    }
    return load();
  }

  static Future<String> _findFontAsset() async {
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    final fonts = manifest
        .listAssets()
        .where(
          (path) =>
              path.toLowerCase().contains('notosansbengali') &&
              path.toLowerCase().endsWith('.ttf'),
        )
        .toList();
    if (fonts.isEmpty) {
      throw StateError('PDF-এর জন্য NotoSansBengali ফন্ট পাওয়া যায়নি।');
    }

    for (final path in fonts) {
      if (path.toLowerCase().contains('regular')) return path;
    }
    return fonts.first;
  }
}
