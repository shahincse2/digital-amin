import '../constants/land_unit_system.dart';
import '../l10n/app_language.dart';

/// ব্যবহারকারীর বেছে নেওয়া সেটিংস (অপরিবর্তনীয়)।
final class AppSettings {
  const AppSettings({
    this.units = LandUnitSystem.standard,
    this.language = AppLanguage.bangla,
  });

  /// বিঘা ও কানির সংজ্ঞা।
  final LandUnitSystem units;

  /// অ্যাপের ভাষা (সংখ্যার অঙ্কও এর সাথে বদলায়)।
  final AppLanguage language;

  AppSettings copyWith({LandUnitSystem? units, AppLanguage? language}) {
    return AppSettings(
      units: units ?? this.units,
      language: language ?? this.language,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is AppSettings &&
      other.units == units &&
      other.language == language;

  @override
  int get hashCode => Object.hash(units, language);
}
