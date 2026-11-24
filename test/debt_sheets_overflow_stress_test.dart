// ignore_for_file: depend_on_referenced_packages
// test/debt_sheets_overflow_stress_test.dart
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
import 'package:buddy/models/debt.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/borrow_lend_screen.dart';

Widget _buildStressSheetApp({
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
      home: Scaffold(
        body: DefaultTextStyle(
          style: TextStyle(height: lineHeightMultiplier),
          child: child,
        ),
      ),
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

  final sampleDebt = DebtModel(
    id: 'debt_1',
    personName: 'Jordan Lee',
    amount: 250.00,
    type: 'lend',
    date: DateTime(2026, 11, 20),
    dueDate: DateTime(2026, 12, 1),
    note: 'Weekend trip tickets and hotel reservation',
    isRepaid: false,
  );

  group('B.4 Add/Edit Debt Sheet & Modals Stress Suite', () {
    for (final lang in ['ml', 'ar', 'de', 'ru', 'hi', 'en']) {
      for (final vp in [const Size(320, 568), const Size(360, 640), const Size(360, 800)]) {
        for (final bottomInset in [0.0, 300.0]) {
          testWidgets(
              'Add/Edit Debt Sheet in $lang on ${vp.width.toInt()}x${vp.height.toInt()} (keyboard: ${bottomInset > 0})',
              (tester) async {
            tester.view.physicalSize = vp;
            tester.view.devicePixelRatio = 1.0;
            addTearDown(() => tester.view.resetPhysicalSize());

            final key = GlobalKey<BorrowLendScreenState>();
            await tester.pumpWidget(
              _buildStressSheetApp(
                child: BorrowLendScreen(
                  key: key,
                  debtsStreamForTesting: Stream.value([sampleDebt]),
                ),
                locale: Locale(lang),
                viewportSize: vp,
                bottomInset: bottomInset,
              ),
            );
            await tester.pump(const Duration(milliseconds: 500));

            // Open Add/Edit sheet
            key.currentState!.openAddEditSheetForTesting(key.currentContext!);
            await tester.pump(const Duration(milliseconds: 600));

            final err = tester.takeException();
            if (err != null) {
              if (err is FlutterError) {
                // ignore: avoid_print
                print('FLUTTER ERROR DEEP:\n${err.toStringDeep()}');
              } else {
                // ignore: avoid_print
                print('ERR IN $lang on $vp:\n$err');
              }
            }
            expect(err, isNull,
                reason: 'Add/Edit sheet in $lang on ${vp.width.toInt()}x${vp.height.toInt()} must not overflow');
          });
        }
      }
    }

    // Partial settle sheet tests
    for (final lang in ['ml', 'ar', 'de', 'ru', 'hi', 'en']) {
      for (final vp in [const Size(320, 568), const Size(360, 640), const Size(360, 800)]) {
        for (final bottomInset in [0.0, 300.0]) {
          testWidgets(
              'Partial Settle Sheet in $lang on ${vp.width.toInt()}x${vp.height.toInt()} (keyboard: ${bottomInset > 0})',
              (tester) async {
            tester.view.physicalSize = vp;
            tester.view.devicePixelRatio = 1.0;
            addTearDown(() => tester.view.resetPhysicalSize());

            final key = GlobalKey<BorrowLendScreenState>();
            await tester.pumpWidget(
              _buildStressSheetApp(
                child: BorrowLendScreen(
                  key: key,
                  debtsStreamForTesting: Stream.value([sampleDebt]),
                ),
                locale: Locale(lang),
                viewportSize: vp,
                bottomInset: bottomInset,
              ),
            );
            await tester.pump(const Duration(milliseconds: 500));

            key.currentState!.showPartialSettleSheetForTesting(key.currentContext!, sampleDebt);
            await tester.pump(const Duration(milliseconds: 600));

            final err = tester.takeException();
            expect(err, isNull,
                reason: 'Partial settle sheet in $lang on ${vp.width.toInt()}x${vp.height.toInt()} must not overflow');
          });
        }
      }
    }

    // Debt detail modal tests
    for (final lang in ['ml', 'ar', 'de', 'ru', 'hi', 'en']) {
      for (final vp in [const Size(320, 568), const Size(360, 640), const Size(360, 800)]) {
        testWidgets(
            'Debt Detail Modal in $lang on ${vp.width.toInt()}x${vp.height.toInt()}',
            (tester) async {
          tester.view.physicalSize = vp;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() => tester.view.resetPhysicalSize());

          final key = GlobalKey<BorrowLendScreenState>();
          await tester.pumpWidget(
            _buildStressSheetApp(
              child: BorrowLendScreen(
                key: key,
                debtsStreamForTesting: Stream.value([sampleDebt]),
              ),
              locale: Locale(lang),
              viewportSize: vp,
              bottomInset: 0.0,
            ),
          );
          await tester.pump(const Duration(milliseconds: 500));

          key.currentState!.showDebtDetailModalForTesting(key.currentContext!, sampleDebt);
          await tester.pump(const Duration(milliseconds: 600));

          final err = tester.takeException();
          if (err != null) {
            if (err is FlutterError) {
              // ignore: avoid_print
              print('DEBT DETAIL MODAL FLUTTER ERROR DEEP:\n${err.toStringDeep()}');
            }
          }
          expect(err, isNull,
              reason: 'Debt detail modal in $lang on ${vp.width.toInt()}x${vp.height.toInt()} must not overflow');
        });
      }
    }

    // Delete dialog tests
    for (final lang in ['ml', 'ar', 'de', 'ru', 'hi', 'en']) {
      for (final vp in [const Size(320, 568), const Size(360, 640), const Size(360, 800)]) {
        testWidgets(
            'Debt Delete Dialog in $lang on ${vp.width.toInt()}x${vp.height.toInt()}',
            (tester) async {
          tester.view.physicalSize = vp;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() => tester.view.resetPhysicalSize());

          final key = GlobalKey<BorrowLendScreenState>();
          await tester.pumpWidget(
            _buildStressSheetApp(
              child: BorrowLendScreen(
                key: key,
                debtsStreamForTesting: Stream.value([sampleDebt]),
              ),
              locale: Locale(lang),
              viewportSize: vp,
              bottomInset: 0.0,
            ),
          );
          await tester.pump(const Duration(milliseconds: 500));

          key.currentState!.confirmDeleteDebtForTesting(key.currentContext!, sampleDebt);
          await tester.pump(const Duration(milliseconds: 600));

          final err = tester.takeException();
          expect(err, isNull,
              reason: 'Debt delete dialog in $lang on ${vp.width.toInt()}x${vp.height.toInt()} must not overflow');
        });
      }
    }
  });
}
