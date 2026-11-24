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

    test('enabled flag is true for active languages and false for unenabled', () {
      expect(languageByCode('en').enabled, isTrue);
      expect(languageByCode('ar').enabled, isTrue);
      expect(languageByCode('hi').enabled, isTrue);
      expect(languageByCode('ml').enabled, isTrue);
      expect(languageByCode('ta').enabled, isTrue);
      expect(languageByCode('te').enabled, isTrue);
      expect(languageByCode('bn').enabled, isTrue);
      expect(languageByCode('mr').enabled, isTrue);
      expect(languageByCode('ur').enabled, isTrue);
      expect(languageByCode('es').enabled, isTrue);
      expect(languageByCode('fr').enabled, isTrue);
      expect(languageByCode('pt').enabled, isTrue);
      expect(languageByCode('de').enabled, isTrue);
      expect(languageByCode('ru').enabled, isTrue);
      expect(languageByCode('tr').enabled, isTrue);
      expect(languageByCode('id').enabled, isTrue);
      expect(languageByCode('ja').enabled, isTrue);
      expect(languageByCode('ko').enabled, isTrue);
      expect(languageByCode('zh').enabled, isTrue);
      expect(languageByCode('it').enabled, isTrue);
      expect(enabledLanguages.map((l) => l.code), containsAll(['en', 'ar', 'hi', 'ml', 'ta', 'te', 'bn', 'mr', 'ur', 'es', 'fr', 'pt', 'de', 'ru', 'tr', 'id', 'it', 'vi', 'ja', 'ko', 'zh']));
    });

    test('all required languages are present', () {
      final codes = supportedLanguages.map((l) => l.code).toSet();
      expect(codes, containsAll(['en', 'ar', 'hi', 'ml', 'ta', 'te', 'bn', 'mr', 'ur', 'es', 'fr', 'pt', 'de', 'ru', 'tr', 'id', 'it', 'vi', 'ja', 'ko', 'zh']));
    });

    test('Arabic and Urdu are RTL, others are LTR', () {
      for (final lang in supportedLanguages) {
        if (lang.code == 'ar' || lang.code == 'ur') {
          expect(lang.isRtl, isTrue, reason: '${lang.code} must be RTL');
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

    test('falls back to English for unsupported or disabled saved code (zz)', () async {
      for (final disabledCode in ['zz', 'invalid']) {
        SharedPreferences.setMockInitialValues({'language_code': disabledCode});
        LocaleService.localeNotifier.value = const Locale('ar');
        await LocaleService.initialize();
        expect(LocaleService.localeNotifier.value.languageCode, 'en',
            reason: '$disabledCode must fall back to en');
      }
    });
  });

  // ─── LocaleService.setLocale ──────────────────────────────────────────────

  group('LocaleService.setLocale', () {
    test('updates localeNotifier immediately', () async {
      await LocaleService.setLocale('ar');
      expect(LocaleService.localeNotifier.value.languageCode, 'ar');
    });

    test('persists to SharedPreferences and marks explicitly selected', () async {
      await LocaleService.setLocale('ar');
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('language_code'), 'ar');
      expect(prefs.getBool('has_explicitly_selected_language'), isTrue);
      expect(LocaleService.hasExplicitlySelectedLanguage, isTrue);
    });

    test('falls back to English for unknown or disabled code', () async {
      await LocaleService.setLocale('zz');
      expect(LocaleService.localeNotifier.value.languageCode, 'en');

      await LocaleService.setLocale('invalid_code');
      expect(LocaleService.localeNotifier.value.languageCode, 'en');
    });

    test('setLocale to ml works', () async {
      await LocaleService.setLocale('ml');
      expect(LocaleService.localeNotifier.value.languageCode, 'ml');
    });

    test('setLocale to ar works', () async {
      await LocaleService.setLocale('ar');
      expect(LocaleService.localeNotifier.value.languageCode, 'ar');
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
    testWidgets('renders enabled languages and supports search filtering',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(
            body: LanguagePickerSheet(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Enabled languages must be present
      expect(find.text('English'), findsWidgets);
      expect(find.text('العربية'), findsOneWidget);
      expect(find.text('Arabic'), findsOneWidget);
      expect(find.text('हिन्दी'), findsOneWidget);
      expect(find.text('Hindi'), findsOneWidget);

      // Search by English name
      await tester.enterText(find.byType(TextField), 'Hindi');
      await tester.pumpAndSettle();
      expect(find.widgetWithText(InkWell, 'Hindi'), findsOneWidget);
      expect(find.widgetWithText(InkWell, 'Arabic'), findsNothing);

      // Search by Native name
      await tester.enterText(find.byType(TextField), 'العربية');
      await tester.pumpAndSettle();
      expect(find.widgetWithText(InkWell, 'العربية'), findsOneWidget);
      expect(find.widgetWithText(InkWell, 'हिन्दी'), findsNothing);
    });

    testWidgets('tapping Arabic updates LocaleService and fires callback',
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

      // Tap Arabic
      final arTile = find.text('العربية');
      await tester.tap(arTile);
      await tester.pumpAndSettle();

      expect(selected?.code, 'ar');
      expect(LocaleService.currentCode, 'ar');
      expect(LocaleService.hasExplicitlySelectedLanguage, isTrue);
    });
  });

  // ─── Firestore Sync & Anti-Overwrite Protection ───────────────────────────

  group('LocaleService Firestore Sync & Anti-Overwrite Protection', () {
    setUp(() {
      LocaleService.resetForTesting();
      LocaleService.currentUserIdForTesting = 'test_user_123';
    });

    tearDown(() {
      LocaleService.resetForTesting();
    });

    test('syncFromFirestore does NOT overwrite explicit local language when remote has legacy default without explicit flag', () async {
      // User explicitly picked Arabic on device (e.g. in onboarding or settings)
      SharedPreferences.setMockInitialValues({
        'language_code': 'ar',
        'has_explicitly_selected_language': true,
      });
      await LocaleService.initialize();
      expect(LocaleService.currentCode, 'ar');
      expect(LocaleService.hasExplicitlySelectedLanguage, isTrue);

      // Remote Firestore document has legacy 'en' default without explicit selection
      Map<String, dynamic>? writtenData;
      LocaleService.firestoreReaderForTesting = (uid) async => {
        'languageCode': 'en',
        // hasExplicitlySelectedLanguage is absent/false
      };
      LocaleService.firestoreWriterForTesting = (uid, data) async {
        writtenData = data;
      };

      await LocaleService.syncFromFirestore();

      // App MUST stay in Arabic — must NOT be clobbered by remote English
      expect(LocaleService.currentCode, 'ar');
      expect(LocaleService.hasExplicitlySelectedLanguage, isTrue);

      // And it must push local explicit language to Firestore to heal the doc
      expect(writtenData, isNotNull);
      expect(writtenData!['languageCode'], 'ar');
      expect(writtenData!['hasExplicitlySelectedLanguage'], isTrue);
    });

    test('syncFromFirestore does NOT overwrite explicit local language when remote document is empty/missing language', () async {
      SharedPreferences.setMockInitialValues({
        'language_code': 'ml',
        'has_explicitly_selected_language': true,
      });
      await LocaleService.initialize();

      Map<String, dynamic>? writtenData;
      LocaleService.firestoreReaderForTesting = (uid) async => <String, dynamic>{};
      LocaleService.firestoreWriterForTesting = (uid, data) async {
        writtenData = data;
      };

      await LocaleService.syncFromFirestore();

      expect(LocaleService.currentCode, 'ml');
      expect(writtenData!['languageCode'], 'ml');
      expect(writtenData!['hasExplicitlySelectedLanguage'], isTrue);
    });

    test('syncFromFirestore updates local when remote has explicit selection on fresh device', () async {
      // Fresh install: user has NOT explicitly selected a language locally
      SharedPreferences.setMockInitialValues({});
      await LocaleService.initialize();
      expect(LocaleService.currentCode, 'en');
      expect(LocaleService.hasExplicitlySelectedLanguage, isFalse);

      // Remote has explicit selection from user's other device
      LocaleService.firestoreReaderForTesting = (uid) async => {
        'languageCode': 'fr',
        'hasExplicitlySelectedLanguage': true,
      };

      await LocaleService.syncFromFirestore();

      expect(LocaleService.currentCode, 'fr');
      expect(LocaleService.hasExplicitlySelectedLanguage, isTrue);

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('language_code'), 'fr');
      expect(prefs.getBool('has_explicitly_selected_language'), isTrue);
    });

    test('syncFromFirestore does NOT overwrite explicit local language even when remote HAS hasExplicitlySelectedLanguage: true with en', () async {
      // User explicitly picked Malayalam on this phone (e.g. during onboarding or settings)
      SharedPreferences.setMockInitialValues({
        'language_code': 'ml',
        'has_explicitly_selected_language': true,
      });
      await LocaleService.initialize();
      expect(LocaleService.currentCode, 'ml');

      // Remote Firestore document has 'en' marked as explicit (e.g. from prior session or historical data)
      Map<String, dynamic>? writtenData;
      LocaleService.firestoreReaderForTesting = (uid) async => {
        'languageCode': 'en',
        'hasExplicitlySelectedLanguage': true,
      };
      LocaleService.firestoreWriterForTesting = (uid, data) async {
        writtenData = data;
      };

      await LocaleService.syncFromFirestore();

      // CRITICAL: Local MUST stay Malayalam — must NEVER convert to English when entering home screen or auto tracking prompt
      expect(LocaleService.currentCode, 'ml');
      expect(LocaleService.hasExplicitlySelectedLanguage, isTrue);

      // And it must heal Firestore by pushing the device's actual selection
      expect(writtenData, isNotNull);
      expect(writtenData!['languageCode'], 'ml');
      expect(writtenData!['hasExplicitlySelectedLanguage'], isTrue);
    });

    test('syncFromFirestore preserves non-English local code even if explicit flag was missing', () async {
      SharedPreferences.setMockInitialValues({
        'language_code': 'ar',
      });
      await LocaleService.initialize();
      expect(LocaleService.currentCode, 'ar');

      Map<String, dynamic>? writtenData;
      LocaleService.firestoreReaderForTesting = (uid) async => {
        'languageCode': 'en',
        'hasExplicitlySelectedLanguage': true,
      };
      LocaleService.firestoreWriterForTesting = (uid, data) async {
        writtenData = data;
      };

      await LocaleService.syncFromFirestore();

      // Must stay in Arabic
      expect(LocaleService.currentCode, 'ar');
      expect(LocaleService.hasExplicitlySelectedLanguage, isTrue);
      expect(writtenData!['languageCode'], 'ar');
    });
  });
}
