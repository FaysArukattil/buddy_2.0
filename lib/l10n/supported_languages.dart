// lib/l10n/supported_languages.dart
//
// Single source of truth for all languages Buddy supports.
//
// To add a new language:
//   1. Create lib/l10n/app_<code>.arb with 100% of the keys from app_en.arb.
//   2. Add one entry to [supportedLanguages] below.
//   3. Run `flutter gen-l10n` (or just `flutter pub get`).
//   Nothing else changes.
//
// A language may only appear in the picker if its ARB file is complete.
// The CI/completeness test in test/l10n/ enforces this.

import 'package:flutter/material.dart';

/// Describes one language the app can display in.
class SupportedLanguage {
  /// BCP-47 language code (e.g. 'en', 'ar', 'hi', 'ml').
  final String code;

  /// Name of the language in English (e.g. 'Arabic').
  final String englishName;

  /// Name of the language in its own script (e.g. 'العربية').
  final String nativeName;

  /// Whether this language is written right-to-left.
  final bool isRtl;

  /// Optional flag emoji (purely cosmetic).
  final String? flagEmoji;

  /// Whether this language is enabled for user selection in this release.
  final bool enabled;

  const SupportedLanguage({
    required this.code,
    required this.englishName,
    required this.nativeName,
    required this.isRtl,
    this.flagEmoji,
    this.enabled = true,
  });

  Locale get locale => Locale(code);
}

/// The ordered list of languages shipped with this release.
///
/// English must always be first (it is the default for new and existing users).
/// For this release, English and Arabic are enabled; Hindi and Malayalam are
/// kept in the registry and ARB files for translation parity but disabled in UI.
const List<SupportedLanguage> supportedLanguages = [
  SupportedLanguage(
    code: 'en',
    englishName: 'English',
    nativeName: 'English',
    isRtl: false,
    flagEmoji: '🇬🇧',
    enabled: true,
  ),
  SupportedLanguage(
    code: 'ar',
    englishName: 'Arabic',
    nativeName: 'العربية',
    isRtl: true,
    flagEmoji: '🇸🇦',
    enabled: true,
  ),
  SupportedLanguage(
    code: 'hi',
    englishName: 'Hindi',
    nativeName: 'हिन्दी',
    isRtl: false,
    flagEmoji: '🇮🇳',
    enabled: true,
  ),
  SupportedLanguage(
    code: 'ml',
    englishName: 'Malayalam',
    nativeName: 'മലയാളം',
    isRtl: false,
    flagEmoji: '🇮🇳',
    enabled: true,
  ),
  SupportedLanguage(
    code: 'ta',
    englishName: 'Tamil',
    nativeName: 'தமிழ்',
    isRtl: false,
    flagEmoji: '🇮🇳',
    enabled: true,
  ),
  SupportedLanguage(
    code: 'te',
    englishName: 'Telugu',
    nativeName: 'తెలుగు',
    isRtl: false,
    flagEmoji: '🇮🇳',
    enabled: true,
  ),
  SupportedLanguage(
    code: 'bn',
    englishName: 'Bengali',
    nativeName: 'বাংলা',
    isRtl: false,
    flagEmoji: '🇮🇳',
    enabled: true,
  ),
  SupportedLanguage(
    code: 'mr',
    englishName: 'Marathi',
    nativeName: 'मराठी',
    isRtl: false,
    flagEmoji: '🇮🇳',
    enabled: true,
  ),
  SupportedLanguage(
    code: 'ur',
    englishName: 'Urdu',
    nativeName: 'اردو',
    isRtl: true,
    flagEmoji: '🇵🇰',
    enabled: true,
  ),
  SupportedLanguage(
    code: 'es',
    englishName: 'Spanish',
    nativeName: 'Español',
    isRtl: false,
    flagEmoji: '🇪🇸',
    enabled: true,
  ),
  SupportedLanguage(
    code: 'fr',
    englishName: 'French',
    nativeName: 'Français',
    isRtl: false,
    flagEmoji: '🇫🇷',
    enabled: true,
  ),
  SupportedLanguage(
    code: 'pt',
    englishName: 'Portuguese (Brazil)',
    nativeName: 'Português (Brasil)',
    isRtl: false,
    flagEmoji: '🇧🇷',
    enabled: true,
  ),
  SupportedLanguage(
    code: 'de',
    englishName: 'German',
    nativeName: 'Deutsch',
    isRtl: false,
    flagEmoji: '🇩🇪',
    enabled: true,
  ),
  SupportedLanguage(
    code: 'ru',
    englishName: 'Russian',
    nativeName: 'Русский',
    isRtl: false,
    flagEmoji: '🇷🇺',
    enabled: true,
  ),
  SupportedLanguage(
    code: 'tr',
    englishName: 'Turkish',
    nativeName: 'Türkçe',
    isRtl: false,
    flagEmoji: '🇹🇷',
    enabled: true,
  ),
  SupportedLanguage(
    code: 'id',
    englishName: 'Indonesian',
    nativeName: 'Bahasa Indonesia',
    isRtl: false,
    flagEmoji: '🇮🇩',
    enabled: true,
  ),
  SupportedLanguage(
    code: 'ja',
    englishName: 'Japanese',
    nativeName: '日本語',
    isRtl: false,
    flagEmoji: '🇯🇵',
    enabled: true,
  ),
  SupportedLanguage(
    code: 'ko',
    englishName: 'Korean',
    nativeName: '한국어',
    isRtl: false,
    flagEmoji: '🇰🇷',
    enabled: true,
  ),
  SupportedLanguage(
    code: 'zh',
    englishName: 'Chinese (Simplified)',
    nativeName: '简体中文',
    isRtl: false,
    flagEmoji: '🇨🇳',
    enabled: true,
  ),
  SupportedLanguage(
    code: 'it',
    englishName: 'Italian',
    nativeName: 'Italiano',
    isRtl: false,
    flagEmoji: '🇮🇹',
    enabled: true,
  ),
  SupportedLanguage(
    code: 'vi',
    englishName: 'Vietnamese',
    nativeName: 'Tiếng Việt',
    isRtl: false,
    flagEmoji: '🇻🇳',
    enabled: true,
  ),
];

/// List of currently enabled languages available for user selection.
List<SupportedLanguage> get enabledLanguages =>
    supportedLanguages.where((l) => l.enabled).toList();

/// Convenience list of [Locale] objects, one per supported language.
/// Used in [MaterialApp.supportedLocales].
final List<Locale> supportedLocales =
    supportedLanguages.map((l) => l.locale).toList();

/// Looks up a [SupportedLanguage] by language code.
/// Returns the English entry if [code] is not found (safe fallback).
SupportedLanguage languageByCode(String code) {
  return supportedLanguages.firstWhere(
    (l) => l.code == code,
    orElse: () => supportedLanguages.first,
  );
}
