import 'package:bangla_pdf_fixer/bangla_pdf_fixer.dart';
import 'package:digital_amin/app/app_fonts.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// PDF-এর বাংলা ফন্ট লোড করে।
///
/// অ্যাপে যে বাংলা ফন্ট আছে ([AppFonts]) সেটিই PDF-এ ব্যবহার হয়। ফন্ট বদলাতে শুধু
/// `assets/fonts/bangla/` ফোল্ডারের ফাইল বদলালেই হয়, এখানে কিছু বদলাতে হয় না।
abstract final class PlotPdfFont {
  static Future<ShapedFont> load() {
    return BanglaFontManager.instance.loadAsset(
      AppFonts.regularAsset,
      name: 'App Bangla Regular',
    );
  }

  /// মোটা (Bold) ফন্ট; ফাইল না থাকলে সাধারণ ফন্টই ফেরত দেয়।
  static Future<ShapedFont> loadBold() async {
    try {
      await rootBundle.load(AppFonts.boldAsset);
    } on FlutterError {
      return load();
    }
    return BanglaFontManager.instance.loadAsset(
      AppFonts.boldAsset,
      name: 'App Bangla Bold',
    );
  }
}
