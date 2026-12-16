import 'land_constants.dart';

/// কানির সংজ্ঞা: এলাকাভেদে দুই রকম চলে।
enum KaniDefinition {
  /// ১২০ বর্গ নল (৮ হাতের নল) = ১৭,২৮০ বর্গফুট।
  governmentNol,

  /// ৪০ শতক = ১৭,৪২৪ বর্গফুট।
  byShotok,
}

/// বিঘার সংজ্ঞা: এলাকাভেদে দুই রকম চলে।
enum BighaDefinition {
  /// ২০ × ২০ বর্গ নল = ১৪,৪০০ বর্গফুট।
  governmentNol,

  /// ৩৩ শতক = ১৪,৩৭৪.৮ বর্গফুট।
  byShotok,
}

/// ব্যবহারকারীর বেছে নেওয়া সংজ্ঞা অনুযায়ী এককগুলো কত বর্গফুট।
///
/// যে এককের এলাকাভেদে মান বদলায় (বিঘা, কাঠা, ছটাক, কানি ও তার ভাগ) সেগুলো
/// এখানে। বাকিগুলো (শতক, একর ইত্যাদি) [LandConstants]-এ স্থির।
/// ডিফল্ট [standard] = সরকারি সূত্র।
final class LandUnitSystem {
  const LandUnitSystem({
    this.kani = KaniDefinition.governmentNol,
    this.bigha = BighaDefinition.governmentNol,
  });

  /// সরকারি সূত্র (ডিফল্ট)।
  static const standard = LandUnitSystem();

  final KaniDefinition kani;
  final BighaDefinition bigha;

  double get squareFeetPerBigha => switch (bigha) {
    BighaDefinition.governmentNol => LandConstants.squareFeetPerBigha,
    BighaDefinition.byShotok => LandConstants.squareFeetPerBighaByShotok,
  };

  /// ১ কাঠা = ১/২০ বিঘা।
  double get squareFeetPerKatha => squareFeetPerBigha / 20;

  /// ১ ছটাক = ১/১৬ কাঠা।
  double get squareFeetPerChotak => squareFeetPerKatha / 16;

  double get squareFeetPerKani => switch (kani) {
    KaniDefinition.governmentNol => LandConstants.squareFeetPerKani,
    KaniDefinition.byShotok => LandConstants.squareFeetPerKaniByShotok,
  };

  /// ১ গণ্ডা = ১/২০ কানি।
  double get squareFeetPerGonda => squareFeetPerKani / 20;

  /// ১ কড়া = ১/৪ গণ্ডা।
  double get squareFeetPerKora => squareFeetPerGonda / 4;

  /// ১ ক্রান্তি = ১/৩ কড়া।
  double get squareFeetPerKranti => squareFeetPerKora / 3;

  /// ১ তিল = ১/২০ ক্রান্তি।
  double get squareFeetPerTil => squareFeetPerKranti / 20;

  LandUnitSystem copyWith({KaniDefinition? kani, BighaDefinition? bigha}) {
    return LandUnitSystem(kani: kani ?? this.kani, bigha: bigha ?? this.bigha);
  }

  @override
  bool operator ==(Object other) =>
      other is LandUnitSystem && other.kani == kani && other.bigha == bigha;

  @override
  int get hashCode => Object.hash(kani, bigha);
}
