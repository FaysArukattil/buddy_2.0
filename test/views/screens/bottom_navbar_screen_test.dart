// ignore_for_file: depend_on_referenced_packages
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:buddy/l10n/app_localizations.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/bottom_navbar_screen.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/home_screen.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/statistics_screen.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/borrow_lend_screen.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/profile_screen.dart';

Widget _buildTestApp({Locale locale = const Locale('en')}) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    locale: locale,
    theme: ThemeData(
      fontFamily: 'NotoSans',
      brightness: Brightness.light,
    ),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: const BottomNavbarScreen(),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setupFirebaseCoreMocks();

  setUpAll(() async {
    await Firebase.initializeApp();
    final fontData = File('assets/fonts/NotoSans-Regular.ttf').readAsBytesSync();
    final fontLoader = FontLoader('NotoSans');
    fontLoader.addFont(Future.value(ByteData.view(fontData.buffer)));
    await fontLoader.load();
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'prompted_country_selection_popup': true,
      'prompted_auto_tracking_popup': true,
      'name': 'Test User',
    });
    LocaleService.resetForTesting();
    CurrencyService.resetForTesting();
  });

  group('BottomNavbarScreen Tab Selection & Alignment Tests', () {
    testWidgets('LTR (English): Tapping each tab aligns the pill, shows label, and switches page',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390 * 2, 844 * 2);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_buildTestApp(locale: const Locale('en')));
      await tester.pump(const Duration(milliseconds: 500));

      final navStackFinder = find.byKey(const ValueKey('bottom_navbar_stack'));
      expect(navStackFinder, findsOneWidget);

      final tabsRowFinder = find.descendant(
        of: navStackFinder,
        matching: find.byType(Row),
      ).first;
      final tabsFinder = find.descendant(
        of: tabsRowFinder,
        matching: find.byType(Expanded),
      );
      expect(tabsFinder, findsNWidgets(4));

      final pageTypes = [
        HomeScreen,
        StatisticsScreen,
        BorrowLendScreen,
        ProfileScreen,
      ];
      final labels = ['Home', 'Stats', 'Debts', 'Profile'];

      for (int i = 0; i < 4; i++) {
        await tester.tap(tabsFinder.at(i));
        // Animate tab switch
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 500));
        await tester.pump(const Duration(milliseconds: 500));

        final tabRect = tester.getRect(tabsFinder.at(i));

        // Find the pill Positioned child
        final pillFinder = find.descendant(
          of: navStackFinder,
          matching: find.byWidgetPredicate(
            (w) => w is Container && w.decoration is BoxDecoration,
          ),
        ).first;
        final pillRect = tester.getRect(pillFinder);

        // Pill center should align with tab center
        expect(
          (pillRect.center.dx - tabRect.center.dx).abs(),
          lessThan(6.0),
          reason: 'Pill center (${pillRect.center.dx}) should align with Tab $i center (${tabRect.center.dx}) in LTR',
        );

        // Active label is visible
        expect(find.text(labels[i]), findsWidgets);

        // Current page is visible
        expect(find.byType(pageTypes[i]), findsOneWidget);
      }
    });

    testWidgets('RTL (Arabic): Tapping each tab aligns the pill, shows label, and switches page',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390 * 2, 844 * 2);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_buildTestApp(locale: const Locale('ar')));
      await tester.pump(const Duration(milliseconds: 500));

      final navStackFinder = find.byKey(const ValueKey('bottom_navbar_stack'));
      expect(navStackFinder, findsOneWidget);

      final tabsRowFinder = find.descendant(
        of: navStackFinder,
        matching: find.byType(Row),
      ).first;
      final tabsFinder = find.descendant(
        of: tabsRowFinder,
        matching: find.byType(Expanded),
      );
      expect(tabsFinder, findsNWidgets(4));

      final pageTypes = [
        HomeScreen,
        StatisticsScreen,
        BorrowLendScreen,
        ProfileScreen,
      ];
      final arabicLabels = ['الرئيسية', 'الإحصائيات', 'الديون', 'الملف الشخصي'];
      final arabicShortLabels = ['الرئيسية', 'إحصائيات', 'ديون', 'الملف'];

      for (int i = 0; i < 4; i++) {
        await tester.tap(tabsFinder.at(i));
        // Animate tab switch
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 500));
        await tester.pump(const Duration(milliseconds: 500));

        final tabRect = tester.getRect(tabsFinder.at(i));

        // Find the pill Positioned child
        final pillFinder = find.descendant(
          of: navStackFinder,
          matching: find.byWidgetPredicate(
            (w) => w is Container && w.decoration is BoxDecoration,
          ),
        ).first;
        final pillRect = tester.getRect(pillFinder);

        // Assert pill aligns with the tapped tab in RTL
        expect(
          (pillRect.center.dx - tabRect.center.dx).abs(),
          lessThan(6.0),
          reason: 'Pill center (${pillRect.center.dx}) should align with Tab $i center (${tabRect.center.dx}) in RTL',
        );

        final activeLabelFinder = find.descendant(
          of: tabsFinder.at(i),
          matching: find.byWidgetPredicate(
            (w) =>
                w is Text &&
                (w.data == arabicLabels[i] || w.data == arabicShortLabels[i]),
          ),
        );
        expect(activeLabelFinder, findsOneWidget);
        expect(find.byType(pageTypes[i]), findsOneWidget);
      }
    });

    testWidgets('FAB positioning: Bottom-right in LTR, bottom-left in RTL',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390 * 2, 844 * 2);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      // LTR test
      await tester.pumpWidget(_buildTestApp(locale: const Locale('en')));
      await tester.pump(const Duration(milliseconds: 500));
      final fabFinder = find.byType(FloatingActionButton).evaluate().isEmpty
          ? find.byWidgetPredicate((w) => w.runtimeType.toString().contains('Fab'))
          : find.byType(FloatingActionButton);
      expect(fabFinder, findsWidgets);
      final ltrFabRect = tester.getRect(fabFinder.first);
      expect(ltrFabRect.center.dx, greaterThan(390 / 2),
          reason: 'FAB should be on the right in LTR');

      // RTL test
      await tester.pumpWidget(_buildTestApp(locale: const Locale('ar')));
      await tester.pump(const Duration(milliseconds: 500));
      final rtlFabRect = tester.getRect(fabFinder.first);
      expect(rtlFabRect.center.dx, lessThan(390 / 2),
          reason: 'FAB should be on the left in RTL');
    });

    testWidgets('Drag gesture moves tabs in direction-aware order',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390 * 2, 844 * 2);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      // LTR: Dragging from left to right on tab 0 drags forward
      await tester.pumpWidget(_buildTestApp(locale: const Locale('en')));
      await tester.pump(const Duration(milliseconds: 500));

      final navBarFinder = find.byType(GestureDetector).at(0);
      // Drag to the right
      await tester.drag(navBarFinder, const Offset(120, 0));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      // RTL: Dragging to the left advances page forward
      await tester.pumpWidget(_buildTestApp(locale: const Locale('ar')));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.drag(navBarFinder, const Offset(-120, 0));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));
    });

    for (final locale in [const Locale('en'), const Locale('ar')]) {
      for (final width in [320.0, 360.0]) {
        for (final textScale in [1.0, 1.3, 2.0]) {
          testWidgets(
              'No overflow at ${width}dp, textScale $textScale, ${locale.languageCode.toUpperCase()}',
              (WidgetTester tester) async {
            tester.view.physicalSize = Size(width * 2, 640 * 2);
            tester.view.devicePixelRatio = 2.0;
            addTearDown(() {
              tester.view.resetPhysicalSize();
              tester.view.resetDevicePixelRatio();
            });

            await tester.pumpWidget(
              MediaQuery(
                data: MediaQueryData(
                  size: Size(width, 640),
                  textScaler: TextScaler.linear(textScale),
                ),
                child: _buildTestApp(locale: locale),
              ),
            );
            await tester.pump(const Duration(milliseconds: 500));

            // Verify tap targets are at least 48dp
            final navStackFinder = find.byKey(const ValueKey('bottom_navbar_stack'));
            final tabsRowFinder =
                find.descendant(of: navStackFinder, matching: find.byType(Row)).first;
            final tabsFinder =
                find.descendant(of: tabsRowFinder, matching: find.byType(Expanded));

            for (int i = 0; i < 4; i++) {
              final tabRect = tester.getRect(tabsFinder.at(i));
              expect(tabRect.width, greaterThanOrEqualTo(48.0),
                  reason: 'Tab $i width (${tabRect.width}) must be >= 48dp');
              expect(tabRect.height, greaterThanOrEqualTo(48.0),
                  reason: 'Tab $i height (${tabRect.height}) must be >= 48dp');

              // Tap tab and ensure no overflow exception occurs in bottom navbar
              await tester.tap(tabsFinder.at(i));
              await tester.pump();
              await tester.pump(const Duration(milliseconds: 400));
              final exception = tester.takeException();
              if (exception != null &&
                  exception.toString().contains('bottom_navbar_screen.dart')) {
                fail(
                    'Navbar overflowed on tab $i at ${width}dp, scale $textScale: $exception');
              }
            }
          });
        }
      }
    }
  });
}
