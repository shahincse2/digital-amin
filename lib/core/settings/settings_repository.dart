import 'package:shared_preferences/shared_preferences.dart';

import '../constants/land_unit_system.dart';
import 'app_settings.dart';

/// সেটিংস ফোনের স্টোরেজে রাখে ও পড়ে।
///
/// অচেনা বা নষ্ট মান পেলে ডিফল্ট (সরকারি সূত্র) ধরে নেয়।
class SettingsRepository {
  SettingsRepository(this._prefs);

  final SharedPreferences _prefs;

  static const kaniKey = 'settings_kani_v1';
  static const bighaKey = 'settings_bigha_v1';

  AppSettings load() {
    final kani = KaniDefinition.values.asNameMap()[_prefs.getString(kaniKey)];
    final bigha =
        BighaDefinition.values.asNameMap()[_prefs.getString(bighaKey)];

    return AppSettings(
      units: LandUnitSystem(
        kani: kani ?? KaniDefinition.governmentNol,
        bigha: bigha ?? BighaDefinition.governmentNol,
      ),
    );
  }

  Future<void> save(AppSettings settings) async {
    await _prefs.setString(kaniKey, settings.units.kani.name);
    await _prefs.setString(bighaKey, settings.units.bigha.name);
  }
}
