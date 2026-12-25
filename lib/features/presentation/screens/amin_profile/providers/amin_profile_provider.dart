import 'dart:convert';

import 'package:digital_amin/core/storage/preferences_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/amin_profile.dart';

/// আমিনের তথ্য ফোনে সেভ রাখে ও পড়ে।
final aminProfileProvider = NotifierProvider<AminProfileNotifier, AminProfile>(
  AminProfileNotifier.new,
);

class AminProfileNotifier extends Notifier<AminProfile> {
  static const _key = 'amin_profile_v1';

  @override
  AminProfile build() {
    final text = ref.read(sharedPreferencesProvider).getString(_key);
    if (text == null) return const AminProfile();

    try {
      final json = jsonDecode(text);
      if (json is Map<String, dynamic>) return AminProfile.fromJson(json);
    } on FormatException {
      // নষ্ট ডেটা হলে ফাঁকা প্রোফাইল; ইউজার আবার লিখে নেবেন।
    }
    return const AminProfile();
  }

  /// নতুন তথ্য সেভ করে; সব ঘরের আগে-পরের ফাঁকা জায়গা কেটে নেয়।
  Future<void> save(AminProfile profile) async {
    final clean = AminProfile(
      name: profile.name.trim(),
      fatherName: profile.fatherName.trim(),
      mobile: profile.mobile.trim(),
      officeName: profile.officeName.trim(),
      address: profile.address.trim(),
      licenseNumber: profile.licenseNumber.trim(),
      licenseAuthority: profile.licenseAuthority.trim(),
    );
    state = clean;
    await ref
        .read(sharedPreferencesProvider)
        .setString(_key, jsonEncode(clean.toJson()));
  }
}
