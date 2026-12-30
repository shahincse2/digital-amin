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

  /// সীমার দূরত্ব-লেখাগুলো কোন সারিতে বসবে (০ = উপরে, ১ = এক ধাপ নিচে)।
  ///
  /// [xs] সীমাগুলোর অবস্থান। আগেরটার খুব কাছে ([minGap]-এর কম) হলে এক ধাপ নিচে বসে,
  /// যাতে দুই লেখা একটার ওপর আরেকটা না পড়ে।
  static List<int> markRows(List<double> xs, {required double minGap}) {
    final rows = <int>[];
    for (var i = 0; i < xs.length; i++) {
      final close = i > 0 && xs[i] - xs[i - 1] < minGap && rows[i - 1] == 0;
      rows.add(close ? 1 : 0);
    }
    return rows;
  }

  /// ট্রাপিজিয়াম/ত্রিভুজের সীমার সংখ্যার সারি (০ থেকে [maxRows] - ১)।
  ///
  /// প্রতিটি সংখ্যা সবচেয়ে উপরের (০) সারিতে বসতে চায়। বসতে হলে একই সারির আগের সংখ্যা থেকে
  /// [minGap] দূরে থাকতে হবে, আর অন্য সারির আগের সংখ্যার দাগ (টিক) যেন তার লেখার ওপর না
  /// পড়ে। কোথাও না বসলে অন্তত একই সারির শর্ত মানে এমন সারিতে, তাও না হলে শেষ সারিতে।
  static List<int> taperMarkRows(
    List<double> xs, {
    required double minGap,
    int maxRows = 4,
  }) {
    final half = minGap / 2;
    final rows = <int>[];

    bool fits(int i, int row, {required bool strict}) {
      for (var k = 0; k < i; k++) {
        final gap = xs[i] - xs[k];
        if (rows[k] == row) {
          if (gap < minGap) return false;
        } else if (strict && gap < half) {
          return false;
        }
      }
      return true;
    }

    for (var i = 0; i < xs.length; i++) {
      var chosen = -1;
      for (final strict in [true, false]) {
        for (var r = 0; r < maxRows && chosen < 0; r++) {
          if (fits(i, r, strict: strict)) chosen = r;
        }
        if (chosen >= 0) break;
      }
      rows.add(chosen < 0 ? maxRows - 1 : chosen);
    }
    return rows;
  }

  /// সীমার সংখ্যাগুলোর সারিতে সবচেয়ে চওড়া ফাঁকা জায়গা, যেখানে ছোট একটি ক্যাপশন বসানো যায়।
  ///
  /// [edge] প্রথম ও শেষ লেখার প্রস্থ (প্রান্ত ঘেঁষে বসে), [half] মাঝের লেখার অর্ধেক প্রস্থ।
  /// নিচে নামানো লেখার দাগ ওই সারি পার হয়, তাই সেটিও জায়গা আটকায়। [minWidth] জায়গা না
  /// পেলে `null`।
  static ({double left, double width})? captionSlot(
    List<double> xs,
    List<int> rows, {
    required double edge,
    required double half,
    required double minWidth,
  }) {
    if (xs.length < 2) return null;
    final total = xs.last;
    final taken = <({double start, double end})>[];
    for (var i = 0; i < xs.length; i++) {
      if (i == 0) {
        taken.add((start: 0, end: edge));
      } else if (i == xs.length - 1) {
        taken.add((start: total - edge, end: total));
      } else if (rows[i] == 0) {
        taken.add((start: xs[i] - half, end: xs[i] + half));
      } else {
        taken.add((start: xs[i] - 3, end: xs[i] + 3));
      }
    }
    taken.sort((a, b) => a.start.compareTo(b.start));

    const margin = 4.0;
    ({double left, double width})? best;
    var cursor = 0.0;
    void consider(double from, double to) {
      final width = to - from - 2 * margin;
      if (width >= minWidth && (best == null || width > best!.width)) {
        best = (left: from + margin, width: width);
      }
    }

    for (final t in taken) {
      if (t.start > cursor) consider(cursor, t.start);
      if (t.end > cursor) cursor = t.end;
    }
    if (total > cursor) consider(cursor, total);
    return best;
  }
}
