// lib/services/locale_service.dart
//
// Manages the user's preferred UI language.
//
// Design mirrors PreferenceService / CurrencyService:
//   - ValueNotifier<Locale> for instant reactive rebuild on change.
//   - SharedPreferences for instant offline startup (no async gap before frame 1).
//   - Firestore sync to users/{uid}.languageCode (optional field; absence → 'en').
//
// Existing users (no saved languageCode) default to English — no forced onboarding.
// New users are shown the language picker in Phase 3 onboarding; this service just
// persists whatever they choose.
//
// NEVER change the currency/country when language changes (they are independent).

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:buddy/l10n/app_localizations.dart';
import 'package:buddy/services/widget_service.dart';
import '../l10n/supported_languages.dart';

class LocaleService {
  LocaleService._();

  static const String _keyLanguageCode = 'language_code';
  static const String _keyHasExplicitlySelectedLanguage =
      'has_explicitly_selected_language';

  /// Reactive notifier. Listen to this to rebuild the app when language changes.
  /// Initial value is English; updated by [initialize] before the first frame is used.
  static final ValueNotifier<Locale> localeNotifier =
      ValueNotifier<Locale>(const Locale('en'));

  /// Current active locale.
  static Locale get currentLocale => localeNotifier.value;

  static bool _hasExplicitlySelectedLanguage = false;
  static bool get hasExplicitlySelectedLanguage =>
      _hasExplicitlySelectedLanguage;

  @visibleForTesting
  static void setHasExplicitlySelectedLanguageForTesting(bool value) {
    _hasExplicitlySelectedLanguage = value;
  }

  @visibleForTesting
  static void setInitializedForTesting(bool value) {
    _initialized = value;
  }

  @visibleForTesting
  static String? currentUserIdForTesting;

  @visibleForTesting
  static Future<Map<String, dynamic>?> Function(String uid)?
      firestoreReaderForTesting;

  @visibleForTesting
  static Future<void> Function(String uid, Map<String, dynamic> data)?
      firestoreWriterForTesting;

  @visibleForTesting
  static void resetForTesting() {
    localeNotifier.value = const Locale('en');
    _hasExplicitlySelectedLanguage = false;
    _initialized = false;
    currentUserIdForTesting = null;
    firestoreReaderForTesting = null;
    firestoreWriterForTesting = null;
  }

  static bool _initialized = false;

  static String? get _currentUserId {
    if (currentUserIdForTesting != null) return currentUserIdForTesting;
    try {
      return FirebaseAuth.instance.currentUser?.uid;
    } catch (_) {
      return null;
    }
  }

  // ─── Initialization ───────────────────────────────────────────────────────

  /// Load the saved language from SharedPreferences (synchronous-fast).
  /// Call this inside _initCoreServices() so it runs in parallel with other init.
  /// Does NOT block the first frame — SharedPreferences is a local disk read.
  static Future<void> initialize() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedCode = prefs.getString(_keyLanguageCode) ?? 'en';
      _hasExplicitlySelectedLanguage =
          prefs.getBool(_keyHasExplicitlySelectedLanguage) ?? false;
      final resolvedCode = _resolveCode(savedCode);
      localeNotifier.value = Locale(resolvedCode);
      _initialized = true;
      debugPrint('🌐 LocaleService: initialized with "$resolvedCode"');

      // Background Firestore sync — does not block first frame.
      syncFromFirestore().catchError((e) {
        debugPrint('⚠️ LocaleService background Firestore sync error: $e');
      });
    } catch (e) {
      debugPrint('⚠️ LocaleService.initialize error: $e');
      // Safe fallback: English.
      localeNotifier.value = const Locale('en');
      _initialized = true;
    }
  }

  // ─── Setters ──────────────────────────────────────────────────────────────

  /// Change the UI language.
  ///
  /// 1. Notifies [localeNotifier] → all [ValueListenableBuilder]s rebuild immediately.
  /// 2. Persists to SharedPreferences (survives kill+reopen).
  /// 3. Syncs to Firestore in the background (survives reinstall + login).
  static Future<void> setLocale(String languageCode) async {
    final code = _resolveCode(languageCode);
    localeNotifier.value = Locale(code);
    _hasExplicitlySelectedLanguage = true;
    _initialized = true;

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_keyLanguageCode, code);
      await prefs.setBool(_keyHasExplicitlySelectedLanguage, true);
    } catch (e) {
      debugPrint('⚠️ LocaleService.setLocale SharedPrefs error: $e');
    }

    syncToFirestore(code);

    // Refresh home screen widgets when language changes
    try {
      WidgetService.refreshWidgets();
    } catch (_) {}
  }

  // ─── Firestore sync ───────────────────────────────────────────────────────

  /// Restore language from Firestore.
  /// Called from [initialize] in the background and from [AppInitHelper] after login.
  static Future<void> syncFromFirestore() async {
    final uid = _currentUserId;
    if (uid == null) return;

    try {
      Map<String, dynamic>? data;
      if (firestoreReaderForTesting != null) {
        data = await firestoreReaderForTesting!(uid);
      } else {
        final doc = await FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .get(const GetOptions(source: Source.serverAndCache));
        if (doc.exists && doc.data() != null) {
          data = doc.data();
        }
      }

      if (data == null) return;

      final prefs = await SharedPreferences.getInstance();
      final localHasExplicit =
          prefs.getBool(_keyHasExplicitlySelectedLanguage) ??
              _hasExplicitlySelectedLanguage;
      final localCode =
          prefs.getString(_keyLanguageCode) ?? localeNotifier.value.languageCode;

      final remoteHasExplicit =
          (data['hasExplicitlySelectedLanguage'] == true);
      final remoteCodeRaw = data['languageCode'];
      final remoteCode =
          (remoteCodeRaw is String && remoteCodeRaw.isNotEmpty)
              ? remoteCodeRaw
              : null;

      // 1. If user explicitly selected a language on this device, OR if the current
      // local language is anything other than English:
      // Local selection ALWAYS wins on this device. Remote Firestore data must NEVER
      // clobber this phone's language (even if remote doc has legacy 'en' with explicit flag).
      // Push local selection to Firestore to heal the doc.
      if (localHasExplicit || localCode != 'en') {
        _hasExplicitlySelectedLanguage = true;
        await prefs.setBool(_keyHasExplicitlySelectedLanguage, true);
        if (remoteCode != localCode || !remoteHasExplicit) {
          await syncToFirestore(localCode);
        }
        return;
      }

      // 2. Only adopt remote language if this device is untouched default English
      // (localHasExplicit is false AND localCode == 'en') AND remote has an explicit non-English selection.
      if (remoteHasExplicit && remoteCode != null && remoteCode != 'en') {
        final resolved = _resolveCode(remoteCode);
        _hasExplicitlySelectedLanguage = true;
        if (localeNotifier.value.languageCode != resolved) {
          localeNotifier.value = Locale(resolved);
          await prefs.setString(_keyLanguageCode, resolved);
          await prefs.setBool(_keyHasExplicitlySelectedLanguage, true);
          debugPrint('🌐 LocaleService: synced from Firestore → "$resolved"');
        }
      }
    } catch (e) {
      debugPrint('⚠️ LocaleService.syncFromFirestore error: $e');
    }
  }

  /// Push current or specified language preference to Firestore.
  static Future<void> syncToFirestore([String? code]) async {
    final uid = _currentUserId;
    if (uid == null) return;
    final targetCode = _resolveCode(code ?? currentCode);

    try {
      final isExplicit =
          _hasExplicitlySelectedLanguage || targetCode != 'en';
      if (firestoreWriterForTesting != null) {
        await firestoreWriterForTesting!(uid, {
          'languageCode': targetCode,
          'hasExplicitlySelectedLanguage': isExplicit,
        });
      } else {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .set({
              'languageCode': targetCode,
              'hasExplicitlySelectedLanguage': isExplicit,
            }, SetOptions(merge: true));
      }
      debugPrint('☁️ LocaleService: synced "$targetCode" to Firestore');
    } catch (e) {
      debugPrint('⚠️ LocaleService Firestore sync error (non-critical): $e');
    }
  }

  // ─── Helpers ──────────────────────────────────────────────────────────────

  /// Returns [code] if it is in [supportedLanguages] and enabled, otherwise 'en'.
  /// Users with saved 'hi' or 'ml' fall back to 'en' in this release.
  static String _resolveCode(String code) {
    final enabledCodes = supportedLanguages
        .where((l) => l.enabled)
        .map((l) => l.code)
        .toSet();
    return enabledCodes.contains(code) ? code : 'en';
  }

  /// Current language code (synchronous).
  static String get currentCode => localeNotifier.value.languageCode;

  static bool get isInitialized => _initialized;
}

// ─── BuildContext extension ───────────────────────────────────────────────────

/// Short accessor: `context.l10n.common_save` instead of
/// `AppLocalizations.of(context).common_save`.
///
/// Usage in any widget:
///   import 'package:buddy/l10n/app_localizations.dart';
///   import 'package:buddy/services/locale_service.dart';
///   ...
///   Text(context.l10n.common_save)
extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n {
    return Localizations.of<AppLocalizations>(this, AppLocalizations) ??
        lookupAppLocalizations(LocaleService.localeNotifier.value);
  }
}
