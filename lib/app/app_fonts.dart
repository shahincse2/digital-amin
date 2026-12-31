/// অ্যাপের বাংলা ফন্টের নাম ও ফাইলের জায়গা (এক জায়গায়, যাতে ফন্ট বদলানো সহজ হয়)।
///
/// ফন্ট বদলাতে: `assets/fonts/bangla/bangla_regular.ttf` (ও চাইলে
/// `bangla_bold.ttf`) বদলে দিন। কোডে হাত দিতে হবে না।
abstract final class AppFonts {
  /// `pubspec.yaml`-এর `fonts:` অংশে এই নামেই ফন্ট ঘোষণা করা থাকে।
  static const family = 'AppBangla';

  static const regularAsset = 'assets/fonts/bangla/bangla_regular.ttf';
  static const boldAsset = 'assets/fonts/bangla/bangla_bold.ttf';
}
