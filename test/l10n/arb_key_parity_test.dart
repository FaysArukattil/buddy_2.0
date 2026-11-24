import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ARB Key Parity & Integrity Tests', () {
    late Map<String, dynamic> en;
    late Map<String, Map<String, dynamic>> translations;

    setUpAll(() {
      en = jsonDecode(File('lib/l10n/app_en.arb').readAsStringSync())
          as Map<String, dynamic>;

      translations = {};
      final dir = Directory('lib/l10n');
      for (final entity in dir.listSync()) {
        if (entity is File &&
            entity.path.endsWith('.arb') &&
            !entity.path.endsWith('app_en.arb')) {
          final filename = entity.uri.pathSegments.last;
          final lang = filename.replaceAll('app_', '').replaceAll('.arb', '');
          translations[lang] = jsonDecode(entity.readAsStringSync())
              as Map<String, dynamic>;
        }
      }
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

      for (final entry in translations.entries) {
        final lang = entry.key;
        final langKeys = getMessageKeys(entry.value);

        final missingInLang = enKeys.difference(langKeys);
        final extraInLang = langKeys.difference(enKeys);

        expect(missingInLang, isEmpty,
            reason: 'Keys in en but missing in $lang: $missingInLang');
        expect(extraInLang, isEmpty,
            reason: 'Keys in $lang but not in en: $extraInLang');
      }
    });

    test('Every key has non-empty values across all languages', () {
      final enKeys = getMessageKeys(en);
      for (final key in enKeys) {
        final enVal = en[key];
        expect(enVal, isA<String>(), reason: '$key in en is not a string');
        expect((enVal as String).trim(), isNotEmpty,
            reason: '$key in en is empty');

        for (final entry in translations.entries) {
          final lang = entry.key;
          final val = entry.value[key];

          expect(val, isA<String>(), reason: '$key in $lang is not a string');
          expect((val as String).trim(), isNotEmpty,
              reason: '$key in $lang is empty');
        }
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

        for (final entry in translations.entries) {
          final lang = entry.key;
          final val = entry.value[key] as String;
          final placeholders = extractPlaceholders(val);

          expect(placeholders, enPlaceholders,
              reason: 'Placeholders mismatch for key "$key" in $lang');
        }
      }
    });

    test('All plural messages contain valid ICU plural forms and "other" fallback', () {
      final enKeys = getMessageKeys(en);
      final pluralKeys =
          enKeys.where((k) => (en[k] as String).contains('plural,')).toList();

      expect(pluralKeys, isNotEmpty);

      for (final key in pluralKeys) {
        for (final entry in translations.entries) {
          final lang = entry.key;
          final val = entry.value[key] as String;

          expect(val.contains('plural,'), isTrue,
              reason: 'Key "$key" in $lang must be an ICU plural expression');
          expect(val.contains('other{'), isTrue,
              reason: 'Key "$key" in $lang must contain an "other{...}" fallback branch');
        }
      }
    });
  });
}
