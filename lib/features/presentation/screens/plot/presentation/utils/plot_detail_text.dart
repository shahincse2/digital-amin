import '../../domain/entities/plot.dart';
import 'mouza_label.dart';

/// প্লটের বিস্তারিত পাতার লেখা তৈরির ছোট ফাংশন (UI ছাড়া, সহজে টেস্ট করা যায়)।
///
/// ফলাফল ASCII অঙ্কে; দেখানোর সময় `.localized` দিয়ে বাংলা অঙ্ক হয়।
abstract final class PlotDetailText {
  /// "মৌজা • ইউনিয়ন • উপজেলা • জেলা"; কিছু না থাকলে বার্তা।
  static String location(Plot plot) {
    final parts = <String>[
      if (plot.mouza.trim().isNotEmpty) mouzaLabel(plot.mouza),
      if (plot.union.trim().isNotEmpty) plot.union,
      if (plot.upazila.trim().isNotEmpty) plot.upazila,
      if (plot.district.trim().isNotEmpty) plot.district,
    ];
    return parts.isEmpty ? 'ঠিকানা দেওয়া হয়নি' : parts.join(' • ');
  }

  /// ঐচ্ছিক ঘর ফাঁকা হলে "দেওয়া হয়নি"।
  static String optional(String? value) {
    if (value == null || value.trim().isEmpty) return 'দেওয়া হয়নি';
    return value;
  }

  /// পূর্ণসংখ্যা হলে দশমিক ছাড়া, নইলে সর্বোচ্চ ২ ঘর (অপ্রয়োজনীয় শূন্য বাদ)।
  static String number(double value) {
    if (value == value.roundToDouble()) return value.toInt().toString();
    return value.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');
  }
}
