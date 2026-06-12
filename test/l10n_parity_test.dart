import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Guards ARB parity: every key in the English template must exist in
/// every other locale (and vice versa) with a non-empty value, so a
/// missing translation fails CI instead of falling back silently.
void main() {
  Map<String, dynamic> loadArb(String path) =>
      json.decode(File(path).readAsStringSync()) as Map<String, dynamic>;

  Set<String> messageKeys(Map<String, dynamic> arb) =>
      arb.keys.where((k) => !k.startsWith('@')).toSet();

  test('app_cs.arb has exactly the keys of app_en.arb', () {
    final en = messageKeys(loadArb('lib/l10n/app_en.arb'));
    final cs = messageKeys(loadArb('lib/l10n/app_cs.arb'));
    expect(cs.difference(en), isEmpty, reason: 'keys only in CS');
    expect(en.difference(cs), isEmpty, reason: 'keys missing from CS');
  });

  test('all translations are non-empty strings', () {
    for (final path in ['lib/l10n/app_en.arb', 'lib/l10n/app_cs.arb']) {
      final arb = loadArb(path);
      for (final key in messageKeys(arb)) {
        expect(
          arb[key],
          allOf(isA<String>(), isNotEmpty),
          reason: '$key in $path',
        );
      }
    }
  });
}
