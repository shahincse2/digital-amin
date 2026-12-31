/// চতুর্ভুজে কোন বাহু ছুঁয়ে সবার ভাগ থাকবে (সাধারণত যেদিকে রাস্তা)।
///
/// ভাগের রেখা ওই বাহু ও তার উল্টো বাহুকে একই অনুপাতে কেটে জোড়ে, তাই প্রত্যেকের জমিই এই বাহুতে
/// লাগে। অংশ ১ বাহুর নামের প্রথম কোণ থেকে শুরু (ক–খ হলে ক, খ–গ হলে খ ...)।
enum QuadStart {
  /// ক–খ বাহুতে (ক থেকে শুরু)।
  ab,

  /// খ–গ বাহুতে (খ থেকে শুরু)।
  bc,

  /// গ–ঘ বাহুতে (গ থেকে শুরু)।
  cd,

  /// ঘ–ক বাহুতে (ঘ থেকে শুরু)।
  da;

  /// খ–গ বা ঘ–ক বাহুতে হলে আকারটা এক ধাপ ঘুরিয়ে (খ-কে ক ধরে) হিসাব হয়।
  bool get isRotated => this == bc || this == da;

  /// গ–ঘ বা ঘ–ক বাহুতে হলে দূরত্ব উল্টো মাথা থেকে মাপা হয়।
  bool get isReversed => this == cd || this == da;

  /// বাহুর দুই মাথার কোণ (ক=০, খ=১, গ=২, ঘ=৩): নামের প্রথম ও দ্বিতীয় কোণ।
  (int, int) get corners => switch (this) {
    ab => (0, 1),
    bc => (1, 2),
    cd => (2, 3),
    da => (3, 0),
  };

  /// অংশ ১ যে কোণ থেকে শুরু। [flip] হলে বাহুর অন্য মাথা থেকে।
  int startCorner({required bool flip}) => flip ? corners.$2 : corners.$1;

  /// [flip] ধরে দূরত্ব উল্টো মাথা থেকে মাপা হয় কি না।
  bool reversedWith({required bool flip}) => isReversed != flip;

  static QuadStart fromName(Object? name, {Object? legacyFromBc}) {
    for (final value in values) {
      if (value.name == name) return value;
    }
    return legacyFromBc == true ? cd : ab;
  }
}
