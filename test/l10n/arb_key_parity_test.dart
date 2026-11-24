import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ARB Key Parity & Integrity Tests', () {
    late Map<String, dynamic> en;
    late Map<String, dynamic> ar;
    late Map<String, dynamic> hi;
    late Map<String, dynamic> ml;

    setUpAll(() {
      en = jsonDecode(File('lib/l10n/app_en.arb').readAsStringSync())
          as Map<String, dynamic>;
      ar = jsonDecode(File('lib/l10n/app_ar.arb').readAsStringSync())
          as Map<String, dynamic>;
      hi = jsonDecode(File('lib/l10n/app_hi.arb').readAsStringSync())
          as Map<String, dynamic>;
      ml = jsonDecode(File('lib/l10n/app_ml.arb').readAsStringSync())
          as Map<String, dynamic>;
    });

    Set<String> getMessageKeys(Map<String, dynamic> arb) {
      return arb.keys.where((k) => !k.startsWith('@')).toSet();
    }

    Set<String> extractPlaceholders(String text) {
      final regex = RegExp(r'\{([a-zA-Z0-9_]+)(?:,[^}]*)?\}');
      return regex.allMatches(text).map((m) => m.group(1)!).toSet();
    }

    test('All ARB files have identical message keys', () {
      final enKeys = getMessageKeys(en);
      final arKeys = getMessageKeys(ar);
      final hiKeys = getMessageKeys(hi);
      final mlKeys = getMessageKeys(ml);

      final missingInAr = enKeys.difference(arKeys);
      final extraInAr = arKeys.difference(enKeys);
      expect(missingInAr, isEmpty,
          reason: 'Keys in en but missing in ar: $missingInAr');
      expect(extraInAr, isEmpty,
          reason: 'Keys in ar but not in en: $extraInAr');

      final missingInHi = enKeys.difference(hiKeys);
      final extraInHi = hiKeys.difference(enKeys);
      expect(missingInHi, isEmpty,
          reason: 'Keys in en but missing in hi: $missingInHi');
      expect(extraInHi, isEmpty,
          reason: 'Keys in hi but not in en: $extraInHi');

      final missingInMl = enKeys.difference(mlKeys);
      final extraInMl = mlKeys.difference(enKeys);
      expect(missingInMl, isEmpty,
          reason: 'Keys in en but missing in ml: $missingInMl');
      expect(extraInMl, isEmpty,
          reason: 'Keys in ml but not in en: $extraInMl');
    });

    test('Every key has non-empty values across all languages', () {
      final enKeys = getMessageKeys(en);
      for (final key in enKeys) {
        final enVal = en[key];
        final arVal = ar[key];
        final hiVal = hi[key];
        final mlVal = ml[key];

        expect(enVal, isA<String>(), reason: '$key in en is not a string');
        expect((enVal as String).trim(), isNotEmpty,
            reason: '$key in en is empty');

        expect(arVal, isA<String>(), reason: '$key in ar is not a string');
        expect((arVal as String).trim(), isNotEmpty,
            reason: '$key in ar is empty');

        expect(hiVal, isA<String>(), reason: '$key in hi is not a string');
        expect((hiVal as String).trim(), isNotEmpty,
            reason: '$key in hi is empty');

        expect(mlVal, isA<String>(), reason: '$key in ml is not a string');
        expect((mlVal as String).trim(), isNotEmpty,
            reason: '$key in ml is empty');
      }
    });

    test('Every message key in app_en.arb has an @description', () {
      final enKeys = getMessageKeys(en);
      for (final key in enKeys) {
        final metaKey = '@$key';
        expect(en.containsKey(metaKey), isTrue,
            reason: '$key is missing metadata key $metaKey in app_en.arb');
        final meta = en[metaKey];
        expect(meta, isA<Map>(),
            reason: '$metaKey in app_en.arb must be a Map');
        final desc = (meta as Map)['description'];
        expect(desc, isNotNull,
            reason: '$metaKey is missing description in app_en.arb');
        expect((desc as String).trim(), isNotEmpty,
            reason: '$metaKey description in app_en.arb is empty');
      }
    });

    test('Placeholders match between English and translations', () {
      final enKeys = getMessageKeys(en);
      for (final key in enKeys) {
        final enPlaceholders = extractPlaceholders(en[key] as String);
        final arPlaceholders = extractPlaceholders(ar[key] as String);
        final hiPlaceholders = extractPlaceholders(hi[key] as String);
        final mlPlaceholders = extractPlaceholders(ml[key] as String);

        expect(arPlaceholders, enPlaceholders,
            reason: 'Placeholders mismatch for key "$key" in Arabic');
        expect(hiPlaceholders, enPlaceholders,
            reason: 'Placeholders mismatch for key "$key" in Hindi');
        expect(mlPlaceholders, enPlaceholders,
            reason: 'Placeholders mismatch for key "$key" in Malayalam');
      }
    });

    test('All plural messages contain valid ICU plural forms and "other" fallback', () {
      final enKeys = getMessageKeys(en);
      final pluralKeys = enKeys.where((k) => (en[k] as String).contains('plural,')).toList();

      expect(pluralKeys, isNotEmpty);

      for (final key in pluralKeys) {
        for (final entry in [
          MapEntry('ar', ar[key] as String),
          MapEntry('hi', hi[key] as String),
          MapEntry('ml', ml[key] as String),
        ]) {
          final lang = entry.key;
          final val = entry.value;

          expect(val.contains('plural,'), isTrue,
              reason: 'Key "$key" in $lang must be an ICU plural expression');
          expect(val.contains('other{'), isTrue,
              reason: 'Key "$key" in $lang must contain an "other{...}" fallback branch');
        }
      }
    });
  });
}
