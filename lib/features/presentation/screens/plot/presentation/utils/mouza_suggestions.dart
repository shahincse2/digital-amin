import '../../domain/entities/plot.dart';

/// আগে সংরক্ষিত প্লট থেকে পাওয়া একটি মৌজা ও তার জে.এল. নম্বর।
class MouzaSuggestion {
  const MouzaSuggestion({required this.name, required this.jlNumber});

  final String name;
  final String jlNumber;
}

/// সংরক্ষিত প্লট থেকে মৌজার সাজেশন বানায় (কোনো UI বা প্যাকেজ ছাড়া)।
class MouzaSuggestions {
  const MouzaSuggestions._();

  /// তুলনার জন্য নাম সাজায়: বাড়তি ফাঁকা বাদ, ইংরেজি হলে ছোট হাতের।
  static String normalize(String text) {
    return text.trim().replaceAll(RegExp(r'\s+'), ' ').toLowerCase();
  }

  /// [plots] থেকে একই জেলা/উপজেলা/ইউনিয়নের মৌজাগুলো আনে।
  ///
  /// একই মৌজা একাধিক প্লটে থাকলে সবচেয়ে নতুন প্লটের জে.এল. নেয়।
  static List<MouzaSuggestion> from(
    List<Plot> plots, {
    String? district,
    String? upazila,
    String? union,
  }) {
    final sorted = [...plots]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    final byName = <String, MouzaSuggestion>{};

    for (final plot in sorted) {
      final name = plot.mouza.trim();
      if (name.isEmpty) continue;
      if (!_matches(plot.district, district)) continue;
      if (!_matches(plot.upazila, upazila)) continue;
      if (!_matches(plot.union, union)) continue;

      byName.putIfAbsent(
        normalize(name),
        () => MouzaSuggestion(name: name, jlNumber: plot.jlNumber.trim()),
      );
    }

    return byName.values.toList()..sort((a, b) => a.name.compareTo(b.name));
  }

  /// [query] লেখা থাকলে তা নামের অংশে আছে এমনগুলো; ফাঁকা হলে সবগুলো।
  static List<MouzaSuggestion> filter(
    List<MouzaSuggestion> all,
    String query,
  ) {
    final q = normalize(query);
    if (q.isEmpty) return all;
    return all.where((item) => normalize(item.name).contains(q)).toList();
  }

  /// [query] হুবহু কোনো সাজেশনের নাম হলে সেটি দেয়।
  static MouzaSuggestion? exact(List<MouzaSuggestion> all, String query) {
    final q = normalize(query);
    if (q.isEmpty) return null;
    for (final item in all) {
      if (normalize(item.name) == q) return item;
    }
    return null;
  }

  static bool _matches(String value, String? wanted) {
    if (wanted == null || wanted.trim().isEmpty) return true;
    return normalize(value) == normalize(wanted);
  }
}
