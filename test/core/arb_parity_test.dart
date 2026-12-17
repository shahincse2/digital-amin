import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

Set<String> _keys(String path) {
  final json =
      jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
  return json.keys.where((key) => !key.startsWith('@')).toSet();
}

Map<String, dynamic> _json(String path) =>
    jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

/// দুই ভাষার ফাইলে একই কী ও একই {placeholder} থাকতেই হবে।
void main() {
  const bn = 'lib/l10n/app_bn.arb';
  const en = 'lib/l10n/app_en.arb';

  test('বাংলা ও ইংরেজি ফাইলে একই কী আছে', () {
    final bnKeys = _keys(bn);
    final enKeys = _keys(en);

    expect(bnKeys.difference(enKeys), isEmpty, reason: 'ইংরেজিতে নেই');
    expect(enKeys.difference(bnKeys), isEmpty, reason: 'বাংলায় নেই');
  });

  test('দুই ভাষার {placeholder} মেলে', () {
    final bnJson = _json(bn);
    final enJson = _json(en);
    final pattern = RegExp(r'\{(\w+)\}');

    for (final key in _keys(bn)) {
      final bnHolders = pattern
          .allMatches(bnJson[key] as String)
          .map((m) => m.group(1))
          .toSet();
      final enHolders = pattern
          .allMatches(enJson[key] as String)
          .map((m) => m.group(1))
          .toSet();
      expect(enHolders, bnHolders, reason: key);
    }
  });
}
