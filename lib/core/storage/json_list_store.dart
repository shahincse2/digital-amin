import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// একটি রেকর্ডের তালিকা JSON আকারে ফোনে রাখে (shared_preferences-এ)।
///
/// সেভ করা ফরম্যাট: `{"version": 1, "items": [...]}`।
/// - একটি রেকর্ড নষ্ট হলে শুধু সেটি বাদ যায়, বাকিগুলো থাকে।
/// - পুরো ফাইল নষ্ট হলে আসল লেখাটি `<key>.corrupt` নামে রেখে দেওয়া হয়,
///   যাতে নতুন সেভ পুরোনো তথ্য মুছে না ফেলে।
class JsonListStore {
  JsonListStore(this._prefs, this.key);

  final SharedPreferences _prefs;
  final String key;

  static const int _version = 1;

  List<T> readAll<T>(T Function(Map<String, dynamic> json) decode) {
    final raw = _prefs.getString(key);
    if (raw == null) return <T>[];

    final Object? data;
    try {
      data = jsonDecode(raw);
    } on FormatException catch (error) {
      _keepCorruptCopy(raw, error);
      return <T>[];
    }

    final items = data is Map<String, dynamic> ? data['items'] : null;
    if (items is! List<dynamic>) {
      _keepCorruptCopy(raw, 'items তালিকা পাওয়া যায়নি');
      return <T>[];
    }

    final result = <T>[];
    for (final item in items) {
      try {
        if (item is Map<String, dynamic>) result.add(decode(item));
      } on Object catch (error) {
        debugPrint('[$key] একটি রেকর্ড পড়া যায়নি, বাদ দেওয়া হলো: $error');
      }
    }
    return result;
  }

  Future<void> writeAll<T>(
    List<T> items,
    Map<String, dynamic> Function(T item) encode,
  ) {
    final data = <String, dynamic>{
      'version': _version,
      'items': [for (final item in items) encode(item)],
    };
    return _prefs.setString(key, jsonEncode(data));
  }

  void _keepCorruptCopy(String raw, Object reason) {
    debugPrint('[$key] সেভ করা তথ্য নষ্ট ($reason)। কপি রাখা হলো।');
    unawaited(_prefs.setString('$key.corrupt', raw));
  }
}
