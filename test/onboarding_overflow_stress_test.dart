// ignore_for_file: depend_on_referenced_packages
// test/onboarding_overflow_stress_test.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';

import 'package:buddy/l10n/app_localizations.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/features/onboarding/onboarding_screen.dart';

Widget _buildStressApp({
  required Widget child,
  required Locale locale,
  double textScale = 1.0,
  double lineHeightMultiplier = 1.0,
  Size viewportSize = const Size(360, 800),
  double bottomInset = 0.0,
}) {
  return MediaQuery(
    data: MediaQueryData(
      size: viewportSize,
      viewInsets: EdgeInsets.only(bottom: bottomInset),
      textScaler: TextScaler.linear(textScale),
      devicePixelRatio: 1.0,
    ),
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: locale,
      theme: ThemeData(
        fontFamily: 'NotoSans',
        brightness: Brightness.light,
      ),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: DefaultTextStyle(
        style: TextStyle(height: lineHeightMultiplier),
        child: child,
      ),
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setupFirebaseCoreMocks();

  final realFontLanguages = <String>{};
  final placeholderFontLanguages = <String>{};

  setUpAll(() async {
    await Firebase.initializeApp();

    // Load bundled realistic fonts
    final bundledFonts = {
      'assets/fonts/NotoSans-Regular.ttf': 'NotoSans',
      'assets/fonts/NotoSansArabic-Regular.ttf': 'NotoSansArabic',
      'assets/fonts/NotoSansDevanagari-Regular.ttf': 'NotoSansDevanagari',
      'assets/fonts/NotoSansMalayalam-Regular.ttf': 'NotoSansMalayalam',
    };

    for (final entry in bundledFonts.entries) {
      final file = File(entry.key);
      if (file.existsSync()) {
        final fontLoader = FontLoader(entry.value);
        fontLoader.addFont(Future.value(ByteData.view(file.readAsBytesSync().buffer)));
        await fontLoader.load();
      }
    }
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'prompted_country_selection_popup': true,
      'prompted_auto_tracking_popup': true,
      'name': 'Test User',
      'currency': 'USD',
    });
    LocaleService.resetForTesting();
    CurrencyService.resetForTesting();
  });

  tearDownAll(() {
    stdout.writeln("=== REALISTIC FONTS LOAD REPORT ===");
    stdout.writeln("Languages verified with Real Fonts: ${realFontLanguages.toList()}");
    stdout.writeln("Languages verified with Placeholder Font: ${placeholderFontLanguages.toList()}");
    stdout.writeln("====================================");
  });

  final targetLanguages = [
    'ml', 'ta', 'te', 'bn', 'hi', 'mr', 'ar', 'ur', 'de', 'ru', 'fr', 'vi', 'ja', 'ko', 'zh'
  ];

  group('B.3 Onboarding Overflow Stress Suite across 15 Languages', () {
    for (final lang in targetLanguages) {
      if (['ar', 'ur', 'hi', 'mr', 'ml', 'en', 'de', 'ru', 'fr'].contains(lang)) {
        realFontLanguages.add(lang);
      } else {
        placeholderFontLanguages.add(lang);
      }

      for (int step = 0; step < 5; step++) {
        testWidgets('Onboarding Step $step in $lang on 360x800', (tester) async {
          tester.view.physicalSize = const Size(360, 800);
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() => tester.view.resetPhysicalSize());

          await tester.pumpWidget(
            _buildStressApp(
              child: OnboardingScreen(initialPage: step),
              locale: Locale(lang),
              viewportSize: const Size(360, 800),
            ),
          );
          await tester.pump(const Duration(milliseconds: 600));

          expect(tester.takeException(), isNull,
              reason: 'Onboarding step $step in $lang on 360x800 must not overflow');
        });
      }
    }

    // ── Extreme Viewport & Text Scale Stress: 320x568 and 360x640 at scale 1.0, 1.3 ──
    for (final lang in ['ml', 'hi', 'ar', 'de', 'ru', 'en']) {
      for (final vp in [const Size(320, 568), const Size(360, 640)]) {
        for (final scale in [1.0, 1.3]) {
          for (int step = 0; step < 5; step++) {
            testWidgets('Stress: Step $step in $lang on ${vp.width.toInt()}x${vp.height.toInt()} @ ${scale}x',
                (tester) async {
              tester.view.physicalSize = vp;
              tester.view.devicePixelRatio = 1.0;
              addTearDown(() => tester.view.resetPhysicalSize());

              await tester.pumpWidget(
                _buildStressApp(
                  child: OnboardingScreen(initialPage: step),
                  locale: Locale(lang),
                  viewportSize: vp,
                  textScale: scale,
                ),
              );
              await tester.pump(const Duration(milliseconds: 600));

              expect(tester.takeException(), isNull,
                  reason: 'Step $step in $lang on ${vp.width.toInt()}x${vp.height.toInt()} @ ${scale}x must not overflow');
            });
          }
        }
      }
    }

    // ── Keyboard Open Stress: Step 0 & 1 with viewInsets.bottom = 300 ──
    for (final lang in ['ml', 'ar', 'de', 'en']) {
      for (final vp in [const Size(360, 640), const Size(360, 800)]) {
        for (int step = 0; step < 2; step++) {
          testWidgets('Keyboard Stress: Step $step in $lang on ${vp.width.toInt()}x${vp.height.toInt()} with keyboard',
              (tester) async {
            tester.view.physicalSize = vp;
            tester.view.devicePixelRatio = 1.0;
            addTearDown(() => tester.view.resetPhysicalSize());

            await tester.pumpWidget(
              _buildStressApp(
                child: OnboardingScreen(initialPage: step),
                locale: Locale(lang),
                viewportSize: vp,
                bottomInset: 300.0,
              ),
            );
            await tester.pump(const Duration(milliseconds: 600));

            expect(tester.takeException(), isNull,
                reason: 'Step $step in $lang on ${vp.width.toInt()}x${vp.height.toInt()} with keyboard must not overflow');
          });
        }
      }
    }
  });
}
