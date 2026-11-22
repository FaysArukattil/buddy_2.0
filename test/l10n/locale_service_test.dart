// test/l10n/locale_service_test.dart
//
// Unit tests for LocaleService and the supported_languages registry.
// Tests run without Firebase (uses SharedPreferences mock).

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:buddy/l10n/app_localizations.dart';
import 'package:buddy/l10n/supported_languages.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/views/widgets/language_picker_sheet.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    // Reset notifier to English for each test.
    LocaleService.localeNotifier.value = const Locale('en');
  });

  // ─── supportedLanguages registry ─────────────────────────────────────────

  group('supportedLanguages registry', () {
    test('English is first (default)', () {
      expect(supportedLanguages.first.code, 'en');
    });

    test('all required languages are present (en, ar, hi, ml)', () {
      final codes = supportedLanguages.map((l) => l.code).toSet();
      expect(codes, containsAll(['en', 'ar', 'hi', 'ml']));
    });

    test('Arabic is RTL, others are LTR', () {
      for (final lang in supportedLanguages) {
        if (lang.code == 'ar') {
          expect(lang.isRtl, isTrue, reason: 'Arabic must be RTL');
        } else {
          expect(lang.isRtl, isFalse, reason: '${lang.code} must be LTR');
        }
      }
    });

    test('every language has a non-empty nativeName and englishName', () {
      for (final lang in supportedLanguages) {
        expect(lang.nativeName.trim(), isNotEmpty,
            reason: '${lang.code} nativeName is empty');
        expect(lang.englishName.trim(), isNotEmpty,
            reason: '${lang.code} englishName is empty');
      }
    });

    test('supportedLocales matches supportedLanguages length', () {
      expect(supportedLocales.length, supportedLanguages.length);
    });

    test('languageByCode returns correct entry', () {
      expect(languageByCode('ar').code, 'ar');
      expect(languageByCode('hi').code, 'hi');
      expect(languageByCode('ml').code, 'ml');
    });

    test('languageByCode falls back to English for unknown code', () {
      expect(languageByCode('zz').code, 'en');
    });
  });

  // ─── LocaleService initialization ────────────────────────────────────────

  group('LocaleService.initialize', () {
    test('defaults to English when no preference saved', () async {
      SharedPreferences.setMockInitialValues({});
      await LocaleService.initialize();
      expect(LocaleService.localeNotifier.value.languageCode, 'en');
    });

    test('restores saved language code from SharedPreferences', () async {
      SharedPreferences.setMockInitialValues({'language_code': 'ar'});
      // Reset to verify it actually loads from prefs.
      LocaleService.localeNotifier.value = const Locale('en');
      await LocaleService.initialize();
      expect(LocaleService.localeNotifier.value.languageCode, 'ar');
    });

    test('falls back to English for unsupported saved code', () async {
      SharedPreferences.setMockInitialValues({'language_code': 'zz'});
      LocaleService.localeNotifier.value = const Locale('en');
      await LocaleService.initialize();
      expect(LocaleService.localeNotifier.value.languageCode, 'en');
    });
  });

  // ─── LocaleService.setLocale ──────────────────────────────────────────────

  group('LocaleService.setLocale', () {
    test('updates localeNotifier immediately', () async {
      await LocaleService.setLocale('ar');
      expect(LocaleService.localeNotifier.value.languageCode, 'ar');
    });

    test('persists to SharedPreferences and marks explicitly selected', () async {
      await LocaleService.setLocale('hi');
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('language_code'), 'hi');
      expect(prefs.getBool('has_explicitly_selected_language'), isTrue);
      expect(LocaleService.hasExplicitlySelectedLanguage, isTrue);
    });

    test('falls back to English for unknown code', () async {
      await LocaleService.setLocale('zz');
      expect(LocaleService.localeNotifier.value.languageCode, 'en');
    });

    test('setLocale to ml works', () async {
      await LocaleService.setLocale('ml');
      expect(LocaleService.localeNotifier.value.languageCode, 'ml');
    });

    test('setLocale to English keeps app in English', () async {
      await LocaleService.setLocale('ar');
      await LocaleService.setLocale('en');
      expect(LocaleService.localeNotifier.value.languageCode, 'en');
    });
  });

  // ─── currentCode helper ───────────────────────────────────────────────────

  group('LocaleService.currentCode', () {
    test('returns current languageCode', () {
      LocaleService.localeNotifier.value = const Locale('hi');
      expect(LocaleService.currentCode, 'hi');
    });
  });

  // ─── LanguagePickerSheet widget tests ─────────────────────────────────────

  group('LanguagePickerSheet', () {
    testWidgets('renders all supported languages with native and English names',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: LanguagePickerSheet(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Check all 4 languages are present
      expect(find.text('English'), findsWidgets);
      expect(find.text('العربية'), findsOneWidget);
      expect(find.text('Arabic'), findsOneWidget);
      expect(find.text('हिन्दी'), findsOneWidget);
      expect(find.text('Hindi'), findsOneWidget);
      expect(find.text('മലയാളം'), findsOneWidget);
      expect(find.text('Malayalam'), findsOneWidget);
    });

    testWidgets('tapping language option updates LocaleService and fires callback',
        (WidgetTester tester) async {
      SupportedLanguage? selected;
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: LanguagePickerSheet(
              onLanguageSelected: (lang) => selected = lang,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Tap Malayalam
      final mlTile = find.text('മലയാളം');
      await tester.tap(mlTile);
      await tester.pumpAndSettle();

      expect(selected?.code, 'ml');
      expect(LocaleService.currentCode, 'ml');
      expect(LocaleService.hasExplicitlySelectedLanguage, isTrue);
    });
  });
}
