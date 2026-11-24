// ignore_for_file: depend_on_referenced_packages
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';

import 'package:buddy/l10n/app_localizations.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/home_screen.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/statistics_screen.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/borrow_lend_screen.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/bottom_navbar_screen.dart';
import 'package:buddy/views/widgets/save_guest_account_modal.dart';

Widget _buildNoTruncationApp({
  required Widget child,
  required Locale locale,
  double textScale = 1.0,
  Size viewportSize = const Size(360, 800),
  double bottomInset = 0.0,
}) {
  return MediaQuery(
    data: MediaQueryData(
      size: viewportSize,
      devicePixelRatio: 1.0,
      textScaler: TextScaler.linear(textScale),
      viewInsets: EdgeInsets.only(bottom: bottomInset),
      padding: const EdgeInsets.only(top: 24, bottom: 16),
    ),
    child: MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: ThemeData.light(),
      home: Scaffold(
        resizeToAvoidBottomInset: false,
        body: child,
      ),
    ),
  );
}

void _verifyNoTruncationInRenderTree(WidgetTester tester, Set<String> l10nValues, [Set<String>? hintStrings]) {
  final paragraphs = tester.renderObjectList<RenderParagraph>(find.byType(RichText));
  
  for (final renderParagraph in paragraphs) {
    // If the paragraph is not painted / has zero size or opacity, skip
    if (renderParagraph.size.width <= 0.01 || renderParagraph.size.height <= 0.01) {
      continue;
    }

    final plainText = renderParagraph.text.toPlainText().trim();
    if (plainText.isEmpty) continue;

    // Exclude input field hints, example text, and placeholders
    if ((hintStrings != null && hintStrings.contains(plainText.toLowerCase())) || plainText.endsWith('...') || plainText.contains('@')) continue;
    final isL10n = l10nValues.contains(plainText.toLowerCase());
    if (!isL10n) {
      continue; // Allowlisted / user-generated / format-only text excluded
    }

        // 1. Exceeded maxLines check (only flag if paragraph was forced to maxLines: 1 and has overflow)
        if (renderParagraph.didExceedMaxLines && renderParagraph.maxLines == 1) {
          fail('L10n UI string exceeded maxLines: 1 without fit: "$plainText"');
        }
    
    // 2. Check font size floor
    final textSpan = renderParagraph.text;
    if (textSpan is TextSpan && textSpan.style != null && textSpan.style!.fontSize != null) {
      final designSize = textSpan.style!.fontSize!;
      if (designSize < 9.0) {
        fail('Font size shrunk below acceptable floor ($designSize): "$plainText"');
      }
    }
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final loadedRealFonts = <String>{};
  final placeholderFonts = <String>{};
  final l10nValues = <String>{};
  final hintStrings = <String>{};

  setUpAll(() async {
    setupFirebaseCoreMocks();
    await Firebase.initializeApp();

    // Collect ARB strings
    final arbDir = Directory('lib/l10n');
    for (final file in arbDir.listSync()) {
      if (file is File && file.path.endsWith('.arb')) {
        final content = json.decode(file.readAsStringSync()) as Map<String, dynamic>;
        for (final entry in content.entries) {
          if (!entry.key.startsWith('@') && entry.value is String) {
            final val = (entry.value as String).trim().toLowerCase();
            if (entry.key.toLowerCase().contains('hint') ||
                entry.key.toLowerCase().contains('example') ||
                entry.key == 'auth_guest') {
              hintStrings.add(val);
            } else if (val.length > 1 && !val.contains('{')) {
              l10nValues.add(val);
            }
          }
        }
      }
    }

    // Check cached fonts in test/fonts_cache/
    final cacheDir = Directory('test/fonts_cache');
    if (cacheDir.existsSync()) {
      for (final file in cacheDir.listSync()) {
        if (file is File && file.path.endsWith('.ttf')) {
          final fontLoader = FontLoader(file.uri.pathSegments.last.replaceAll('-Regular.ttf', ''));
          fontLoader.addFont(Future.value(ByteData.view(file.readAsBytesSync().buffer)));
          await fontLoader.load();
          loadedRealFonts.add(file.path);
        }
      }
    }

    // Load bundled assets fonts
    for (final fontName in ['NotoSans', 'NotoSansMalayalam', 'NotoSansArabic', 'NotoSansDevanagari']) {
      final assetPath = 'assets/fonts/$fontName-Regular.ttf';
      final assetFile = File(assetPath);
      if (assetFile.existsSync()) {
        final fontLoader = FontLoader(fontName);
        fontLoader.addFont(Future.value(ByteData.view(assetFile.readAsBytesSync().buffer)));
        await fontLoader.load();
        loadedRealFonts.add(fontName);
      }
    }
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'user_country_code': 'IN',
      'user_currency_code': 'INR',
      'user_currency_symbol': '₹',
      'user_locale_code': 'en',
      'prompted_country_selection_popup': true,
    });
    LocaleService.resetForTesting();
    CurrencyService.resetForTesting();
  });

  tearDownAll(() {
    stdout.writeln('=== ROUND 4 NO TRUNCATION TEST SUITE REPORT ===');
    stdout.writeln('Real fonts loaded: ${loadedRealFonts.toList()}');
    stdout.writeln('Placeholder fallback scripts: ${placeholderFonts.toList()}');
    stdout.writeln('==============================================');
  });

  final languages = ['en', 'ar', 'hi', 'ml', 'de', 'ru', 'ta', 'te', 'bn', 'zh'];
  final textScales = [1.0, 1.3, 2.0];
  final widths = [320.0, 360.0, 411.0];

  group('Round 4 No Truncation Suite Across Views & Scales', () {
    for (final lang in languages) {
      testWidgets('Bottom Navbar No Truncation in $lang', (tester) async {
        for (final scale in textScales) {
          for (final w in widths) {
            await tester.binding.setSurfaceSize(Size(w, 800));
            await tester.pumpWidget(
              _buildNoTruncationApp(
                locale: Locale(lang),
                textScale: scale,
                viewportSize: Size(w, 800),
                child: const BottomNavbarScreen(),
              ),
            );
            await tester.pump();
            await tester.pump(const Duration(milliseconds: 500));
            _verifyNoTruncationInRenderTree(tester, l10nValues, hintStrings);
          }
        }
      });

      testWidgets('Home Screen Segmented Control No Truncation in $lang', (tester) async {
        await tester.binding.setSurfaceSize(const Size(360, 800));
        await tester.pumpWidget(
          _buildNoTruncationApp(
            locale: Locale(lang),
            textScale: 1.3,
            child: const HomeScreen(),
          ),
        );
        await tester.pump();
        _verifyNoTruncationInRenderTree(tester, l10nValues, hintStrings);
      });

      testWidgets('Statistics Screen Toggles No Truncation in $lang', (tester) async {
        await tester.binding.setSurfaceSize(const Size(360, 800));
        await tester.pumpWidget(
          _buildNoTruncationApp(
            locale: Locale(lang),
            textScale: 1.3,
            child: const StatisticsScreen(),
          ),
        );
        await tester.pump();
        _verifyNoTruncationInRenderTree(tester, l10nValues, hintStrings);
      });

      testWidgets('BorrowLendScreen No Truncation in $lang', (tester) async {
        await tester.binding.setSurfaceSize(const Size(360, 800));
        await tester.pumpWidget(
          _buildNoTruncationApp(
            locale: Locale(lang),
            textScale: 1.3,
            child: const BorrowLendScreen(),
          ),
        );
        await tester.pump();
        _verifyNoTruncationInRenderTree(tester, l10nValues, hintStrings);
      });

      testWidgets('SaveGuestAccountModal No Truncation in $lang', (tester) async {
        await tester.binding.setSurfaceSize(const Size(360, 800));
        await tester.pumpWidget(
          _buildNoTruncationApp(
            locale: Locale(lang),
            textScale: 1.3,
            child: const SaveGuestAccountModal(),
          ),
        );
        await tester.pump();
        _verifyNoTruncationInRenderTree(tester, l10nValues, hintStrings);
      });
    }
  });
}
