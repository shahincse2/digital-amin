/// JSON map থেকে নিরাপদে মান পড়ার সহায়ক।
///
/// মান না থাকলে বা ভুল ধরনের হলে [FormatException] দেয়, যাতে
/// নষ্ট একটি রেকর্ড বাকি রেকর্ডগুলোকে নষ্ট না করে।
extension JsonFields on Map<String, dynamic> {
  String reqString(String key) {
    final value = this[key];
    if (value is String) return value;
    throw FormatException('"$key" ঘরটি লেখা হতে হবে।');
  }

  String? optString(String key) {
    final value = this[key];
    return value is String ? value : null;
  }

  double reqDouble(String key) {
    final value = this[key];
    if (value is num) return value.toDouble();
    throw FormatException('"$key" ঘরটি সংখ্যা হতে হবে।');
  }

  bool boolOr(String key, {required bool fallback}) {
    final value = this[key];
    return value is bool ? value : fallback;
  }

  /// সময় UTC-তে সেভ হয়, পড়ার সময় ফোনের স্থানীয় সময়ে ফেরে।
  DateTime reqDate(String key) => DateTime.parse(reqString(key)).toLocal();

  Map<String, dynamic> reqMap(String key) {
    final value = this[key];
    if (value is Map<String, dynamic>) return value;
    throw FormatException('"$key" ঘরটি ম্যাপ হতে হবে।');
  }

  Map<String, dynamic>? optMap(String key) {
    final value = this[key];
    return value is Map<String, dynamic> ? value : null;
  }
}
