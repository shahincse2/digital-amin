/// ছবিতে ঘরের আপেক্ষিক মাপ ঠিক করার হিসাব।
///
/// আসল অনুপাত আর সমান ভাগ আধাআধি মেশানো হয়, যাতে খুব ছোট ভাগও এত বড় থাকে
/// যে ভেতরে লেখা বসে, আবার বড়-ছোট পার্থক্য বোঝা যায়।
abstract final class PartitionLayout {
  /// প্রতিটি ভাগের জন্য ০–১ ওজন; যোগফল ১।
  static List<double> weights(List<double> areas) {
    if (areas.isEmpty) return const [];
    final sum = areas.fold<double>(0, (a, b) => a + b);
    final equal = 1 / areas.length;
    if (sum <= 0) return List.filled(areas.length, equal);
    return [for (final a in areas) 0.5 * (a / sum) + 0.5 * equal];
  }
}
