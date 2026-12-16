import '../constants/land_unit_system.dart';

/// ব্যবহারকারীর বেছে নেওয়া সেটিংস (অপরিবর্তনীয়)।
final class AppSettings {
  const AppSettings({this.units = LandUnitSystem.standard});

  /// বিঘা ও কানির সংজ্ঞা।
  final LandUnitSystem units;

  AppSettings copyWith({LandUnitSystem? units}) {
    return AppSettings(units: units ?? this.units);
  }

  @override
  bool operator ==(Object other) => other is AppSettings && other.units == units;

  @override
  int get hashCode => units.hashCode;
}
