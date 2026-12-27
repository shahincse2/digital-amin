/// প্লটের চৌহদ্দি: চার দিকে কী আছে (রাস্তা, পাশের জমির মালিক ইত্যাদি)।
///
/// সব ঘর ঐচ্ছিক; না থাকলে ফাঁকা লেখা। লেখা যেমন দেওয়া হয়েছে তেমনই থাকে।
class PlotBoundaries {
  const PlotBoundaries({
    this.north = '',
    this.south = '',
    this.east = '',
    this.west = '',
  });

  factory PlotBoundaries.fromJson(Map<String, dynamic>? json) {
    String read(String key) => (json?[key] as String?)?.trim() ?? '';
    return PlotBoundaries(
      north: read('north'),
      south: read('south'),
      east: read('east'),
      west: read('west'),
    );
  }

  final String north;
  final String south;
  final String east;
  final String west;

  /// চার দিকের কোনোটিতেই কিছু লেখা না থাকলে `true`।
  bool get isEmpty =>
      north.trim().isEmpty &&
      south.trim().isEmpty &&
      east.trim().isEmpty &&
      west.trim().isEmpty;

  /// ফাঁকা জায়গা কেটে নতুন মান।
  PlotBoundaries trimmed() => PlotBoundaries(
    north: north.trim(),
    south: south.trim(),
    east: east.trim(),
    west: west.trim(),
  );

  Map<String, dynamic> toJson() => {
    'north': north,
    'south': south,
    'east': east,
    'west': west,
  };

  @override
  bool operator ==(Object other) =>
      other is PlotBoundaries &&
      other.north == north &&
      other.south == south &&
      other.east == east &&
      other.west == west;

  @override
  int get hashCode => Object.hash(north, south, east, west);
}
