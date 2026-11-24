// ignore_for_file: depend_on_referenced_packages
// test/onboarding_showcase_overflow_test.dart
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

Widget _buildApp({
  required Widget child,
  required Locale locale,
  double textScale = 1.0,
  Size viewportSize = const Size(360, 800),
}) {
  return MediaQuery(
    data: MediaQueryData(
      size: viewportSize,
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
      home: Scaffold(body: child),
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setupFirebaseCoreMocks();

  setUpAll(() async {
    await Firebase.initializeApp();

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

  final languages = AppLocalizations.supportedLocales.map((l) => l.languageCode).toList();

  group('Onboarding Showcase Animation Overflow Tests across 21 Languages', () {
    for (final lang in languages) {
      testWidgets('Onboarding Step 4 Hub Tabs (Heatmap, Debt, Categories) in $lang', (tester) async {
        tester.view.physicalSize = const Size(360, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() => tester.view.resetPhysicalSize());

        await tester.pumpWidget(
          _buildApp(
            child: const OnboardingScreen(initialPage: 4),
            locale: Locale(lang),
          ),
        );
        await tester.pump(const Duration(milliseconds: 200));

        // Tab 0: Heatmap
        expect(tester.takeException(), isNull, reason: 'Tab 0 (Heatmap) in $lang on 360x800 must not overflow');

        // Tap Tab 1: Debt
        final debtTabFinder = find.byKey(const ValueKey('hub_tab_0'));
        expect(debtTabFinder, findsOneWidget);
        
        // Tap second tab in segmented bar
        await tester.tap(find.text(AppLocalizations.of(tester.element(find.byType(OnboardingScreen))).onboarding_tab_borrow_lend));
        await tester.pump(const Duration(milliseconds: 350));
        expect(tester.takeException(), isNull, reason: 'Tab 1 (Debt) in $lang on 360x800 must not overflow');

        // Tap Tab 2: Categories
        await tester.tap(find.text(AppLocalizations.of(tester.element(find.byType(OnboardingScreen))).onboarding_tab_categories));
        await tester.pump(const Duration(milliseconds: 350));
        expect(tester.takeException(), isNull, reason: 'Tab 2 (Categories) in $lang on 360x800 must not overflow');
      });
    }
  });
}
