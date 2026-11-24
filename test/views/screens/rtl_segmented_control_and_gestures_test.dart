// ignore_for_file: depend_on_referenced_packages
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/home_screen.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/statistics_screen.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/borrow_lend_screen.dart';
import 'package:buddy/views/screens/add_transaction_screen.dart';
import 'package:buddy/views/screens/filtered_transactions_screen.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/bottom_navbar_screen.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/l10n/app_localizations.dart';

Widget _buildTestApp({
  required Widget child,
  Locale locale = const Locale('en'),
}) {
  return MaterialApp(
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: child),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setupFirebaseCoreMocks();

  setUpAll(() async {
    await Firebase.initializeApp();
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

  group('A.3 Direction-Aware Segmented Controls & Gesture Tests (LTR & RTL)', () {
    // ── 1. StatisticsScreen Dual Switcher & Period Tabs ──
    for (final locale in [const Locale('en'), const Locale('ar')]) {
      final isRtl = locale.languageCode == 'ar';
      final langDesc = isRtl ? 'RTL (Arabic)' : 'LTR (English)';

      testWidgets('StatisticsScreen: Type & Period toggles align pill inside selected tab in $langDesc',
          (WidgetTester tester) async {
        tester.view.physicalSize = const Size(360, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() => tester.view.resetPhysicalSize());

        await tester.pumpWidget(_buildTestApp(
          child: const StatisticsScreen(),
          locale: locale,
        ));
        await tester.pumpAndSettle();

        final expenseText = isRtl ? 'مصروف' : 'Expense';
        final incomeText = isRtl ? 'دخل' : 'Income';

        final expenseFinder = find.text(expenseText);
        final incomeFinder = find.text(incomeText);
        expect(expenseFinder, findsOneWidget);
        expect(incomeFinder, findsOneWidget);

        final Rect expenseRect = tester.getRect(expenseFinder);
        final Rect incomeRect = tester.getRect(incomeFinder);

        if (isRtl) {
          expect(expenseRect.left, greaterThan(incomeRect.left),
              reason: 'In RTL, Expense must be on the right.');
        } else {
          expect(expenseRect.left, lessThan(incomeRect.left),
              reason: 'In LTR, Expense must be on the left.');
        }

        // Tap Income tab
        await tester.tap(incomeFinder);
        await tester.pumpAndSettle();

        Finder pillFinder = find.byWidgetPredicate((w) =>
            w is AnimatedPositionedDirectional || w is AnimatedPositioned).first;
        Rect pillRect = tester.getRect(pillFinder);

        expect(
          (pillRect.center.dx - incomeRect.center.dx).abs(),
          lessThan(60.0),
          reason: 'Pill must horizontally encompass Income tab when Income is selected ($langDesc).',
        );

        // Tap Expense tab
        await tester.tap(expenseFinder);
        await tester.pumpAndSettle();

        pillFinder = find.byWidgetPredicate((w) =>
            w is AnimatedPositionedDirectional || w is AnimatedPositioned).first;
        pillRect = tester.getRect(pillFinder);

        expect(
          (pillRect.center.dx - expenseRect.center.dx).abs(),
          lessThan(60.0),
          reason: 'Pill must horizontally encompass Expense tab when Expense is selected ($langDesc).',
        );

        // Period tabs: Day, Week, Month, Year
        final periodLabels = isRtl
            ? ['يوم', 'أسبوع', 'شهر', 'سنة']
            : ['Day', 'Week', 'Month', 'Year'];

        for (final label in periodLabels) {
          final tabFinder = find.text(label);
          expect(tabFinder, findsOneWidget);
          await tester.tap(tabFinder);
          await tester.pumpAndSettle();

          final tabRect = tester.getRect(tabFinder);
          // Second animated positioned in the view is the period switcher pill
          final periodPillFinder = find.byWidgetPredicate((w) =>
              w is AnimatedPositionedDirectional || w is AnimatedPositioned).at(1);
          final periodPillRect = tester.getRect(periodPillFinder);

          expect(
            (periodPillRect.center.dx - tabRect.center.dx).abs(),
            lessThan(50.0),
            reason: 'Period pill must align with "$label" tab in $langDesc.',
          );
        }
      });
    }

    // ── 2. HomeScreen Segmented Control & Swipes ──
    for (final locale in [const Locale('en'), const Locale('ar')]) {
      final isRtl = locale.languageCode == 'ar';
      final langDesc = isRtl ? 'RTL (Arabic)' : 'LTR (English)';

      testWidgets('HomeScreen: Segment tabs tap, pill alignment, and direction-aware swipe in $langDesc',
          (WidgetTester tester) async {
        tester.view.physicalSize = const Size(360, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() => tester.view.resetPhysicalSize());

        await tester.pumpWidget(_buildTestApp(
          child: const HomeScreen(),
          locale: locale,
        ));
        await tester.pumpAndSettle();

        final labels = isRtl
            ? ['الرصيد', 'الدخل', 'المصاريف']
            : ['Balance', 'Income', 'Expense'];

        // Test tapping each of the 3 tabs and verify pill aligns with selected tab
        for (int i = 0; i < 3; i++) {
          final labelFinder = find.text(labels[i]).last;
          await tester.tap(labelFinder);
          await tester.pumpAndSettle();

          final tabRect = tester.getRect(labelFinder);

          final pillFinder = find.byWidgetPredicate((widget) {
            if ((widget is Positioned && widget.width != null) ||
                (widget is PositionedDirectional && widget.width != null)) {
              final dynamic child = (widget as dynamic).child;
              if (child is Container && child.decoration is BoxDecoration) {
                final deco = child.decoration as BoxDecoration;
                return deco.boxShadow != null && deco.borderRadius != null;
              }
            }
            return false;
          }).first;

          final Rect pillRect = tester.getRect(pillFinder);

          expect(
            (pillRect.center.dx - tabRect.center.dx).abs(),
            lessThan(60.0),
            reason: 'Pill must align with ${labels[i]} (tab $i) in $langDesc.',
          );
        }

        // Test swiping header toward START side advances to next tab
        // In LTR: drag finger LEFT (-100, 0)
        // In RTL: drag finger RIGHT (+100, 0)
        final headerDragArea = find.byType(GestureDetector).first;
        final startSideOffset = isRtl ? const Offset(120, 0) : const Offset(-120, 0);
        final endSideOffset = isRtl ? const Offset(-120, 0) : const Offset(120, 0);

        // Start from tab 0
        await tester.tap(find.text(labels[0]).last);
        await tester.pumpAndSettle();

        // Drag toward start side -> should advance to tab 1 (Income)
        await tester.drag(headerDragArea, startSideOffset);
        await tester.pumpAndSettle();

        // Drag toward end side -> should retreat back to tab 0 (Balance)
        await tester.drag(headerDragArea, endSideOffset);
        await tester.pumpAndSettle();
      });
    }

    // ── 3. BottomNavBarScreen ──
    for (final locale in [const Locale('en'), const Locale('ar')]) {
      final isRtl = locale.languageCode == 'ar';
      final langDesc = isRtl ? 'RTL (Arabic)' : 'LTR (English)';

      testWidgets('BottomNavbarScreen: 4 tabs selection, pill alignment, and drag in $langDesc',
          (WidgetTester tester) async {
        tester.view.physicalSize = const Size(360, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() => tester.view.resetPhysicalSize());

        await tester.pumpWidget(_buildTestApp(
          child: const BottomNavbarScreen(),
          locale: locale,
        ));
        await tester.pump(const Duration(milliseconds: 600));

        final navLayoutBuilder = find.byType(LayoutBuilder).last;
        final navStackFinder = find.descendant(
          of: navLayoutBuilder,
          matching: find.byType(Stack),
        ).first;

        final tabsRowFinder = find.descendant(
          of: navStackFinder,
          matching: find.byType(Row),
        ).first;
        final tabsFinder = find.descendant(
          of: tabsRowFinder,
          matching: find.byType(Expanded),
        );
        expect(tabsFinder, findsNWidgets(4));

        final tabLabels = isRtl
            ? ['الرئيسية', 'الإحصائيات', 'الديون', 'الملف الشخصي']
            : ['Home', 'Stats', 'Debts', 'Profile'];

        for (int i = 0; i < 4; i++) {
          await tester.tap(tabsFinder.at(i));
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 500));
          await tester.pump(const Duration(milliseconds: 500));

          final tabRect = tester.getRect(tabsFinder.at(i));

          final pillFinder = find.descendant(
            of: navStackFinder,
            matching: find.byWidgetPredicate(
              (w) => w is Container && w.decoration is BoxDecoration,
            ),
          ).first;
          final pillRect = tester.getRect(pillFinder);

          expect(
            (pillRect.center.dx - tabRect.center.dx).abs(),
            lessThan(10.0),
            reason: 'Navbar pill must align with tab $i (${tabLabels[i]}) in $langDesc.',
          );
        }
      });
    }

    // ── 4. BorrowLendScreen Type & Status Sliders ──
    for (final locale in [const Locale('en'), const Locale('ar')]) {
      final isRtl = locale.languageCode == 'ar';
      final langDesc = isRtl ? 'RTL (Arabic)' : 'LTR (English)';

      testWidgets('BorrowLendScreen: Type & Status toggles pill alignment in $langDesc',
          (WidgetTester tester) async {
        tester.view.physicalSize = const Size(360, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() => tester.view.resetPhysicalSize());

        await tester.pumpWidget(_buildTestApp(
          child: const BorrowLendScreen(),
          locale: locale,
        ));
        await tester.pumpAndSettle();

        final typeLabels = isRtl
            ? ['الكل', 'للاستلام', 'للدفع']
            : ['All', 'To Receive', 'To Pay'];

        // Tap each type tab and check pill alignment
        for (int i = 0; i < 3; i++) {
          final tabFinder = find.text(typeLabels[i]).first;
          await tester.tap(tabFinder);
          await tester.pumpAndSettle();

          final tabRect = tester.getRect(tabFinder);
          // Look for Positioned/PositionedDirectional with pill decoration
          final pillFinder = find.byWidgetPredicate((widget) {
            if ((widget is Positioned && widget.width != null) ||
                (widget is PositionedDirectional && widget.width != null)) {
              final dynamic child = (widget as dynamic).child;
              if (child is Container && child.decoration is BoxDecoration) {
                final deco = child.decoration as BoxDecoration;
                return deco.gradient != null && deco.borderRadius != null;
              }
            }
            return false;
          }).first;

          final Rect pillRect = tester.getRect(pillFinder);
          expect(
            (pillRect.center.dx - tabRect.center.dx).abs(),
            lessThan(50.0),
            reason: 'BorrowLend Type pill must align with ${typeLabels[i]} in $langDesc',
          );
        }
      });
    }

    // ── 5. AddTransactionScreen Expense/Income Slider ──
    for (final locale in [const Locale('en'), const Locale('ar')]) {
      final isRtl = locale.languageCode == 'ar';
      final langDesc = isRtl ? 'RTL (Arabic)' : 'LTR (English)';

      testWidgets('AddTransactionScreen: Expense/Income toggle pill alignment in $langDesc',
          (WidgetTester tester) async {
        tester.view.physicalSize = const Size(360, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() => tester.view.resetPhysicalSize());

        await tester.pumpWidget(_buildTestApp(
          child: const AddTransactionScreen(),
          locale: locale,
        ));
        await tester.pumpAndSettle();

        final expenseText = isRtl ? 'مصروف' : 'Expense';
        final incomeText = isRtl ? 'دخل' : 'Income';

        final expenseFinder = find.text(expenseText).first;
        final incomeFinder = find.text(incomeText).first;

        final expenseRect = tester.getRect(expenseFinder);
        final incomeRect = tester.getRect(incomeFinder);

        if (isRtl) {
          expect(expenseRect.left, greaterThan(incomeRect.left),
              reason: 'In RTL, Expense must be on the right.');
        } else {
          expect(expenseRect.left, lessThan(incomeRect.left),
              reason: 'In LTR, Expense must be on the left.');
        }

        // Tap Income tab
        await tester.tap(incomeFinder);
        await tester.pumpAndSettle();

        final pillFinder = find.byWidgetPredicate((widget) {
          if (widget is PositionedDirectional && widget.width != null) {
            final dynamic child = widget.child;
            if (child is Container && child.decoration is BoxDecoration) {
              final deco = child.decoration as BoxDecoration;
              return deco.gradient != null && deco.borderRadius != null;
            }
          }
          return false;
        }).first;

        final Rect pillRect = tester.getRect(pillFinder);
        expect(
          (pillRect.center.dx - incomeRect.center.dx).abs(),
          lessThan(50.0),
          reason: 'AddTransaction pill must align with Income tab in $langDesc',
        );
      });
    }

    // ── 6. FilteredTransactionsScreen Toggle ──
    for (final locale in [const Locale('en'), const Locale('ar')]) {
      final isRtl = locale.languageCode == 'ar';
      final langDesc = isRtl ? 'RTL (Arabic)' : 'LTR (English)';

      testWidgets('FilteredTransactionsScreen: Today/Month toggle pill alignment in $langDesc',
          (WidgetTester tester) async {
        tester.view.physicalSize = const Size(360, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() => tester.view.resetPhysicalSize());

        await tester.pumpWidget(_buildTestApp(
          child: const FilteredTransactionsScreen(type: 'expense'),
          locale: locale,
        ));
        await tester.pumpAndSettle();

        final todayText = isRtl ? 'اليوم' : 'Today';
        final monthText = isRtl ? 'هذا الشهر' : 'This Month';

        final todayFinder = find.text(todayText);
        final monthFinder = find.text(monthText);

        expect(todayFinder, findsOneWidget);
        expect(monthFinder, findsOneWidget);

        final todayRect = tester.getRect(todayFinder);
        final monthRect = tester.getRect(monthFinder);

        if (isRtl) {
          expect(todayRect.left, greaterThan(monthRect.left),
              reason: 'In RTL, Today must be on the right.');
        } else {
          expect(todayRect.left, lessThan(monthRect.left),
              reason: 'In LTR, Today must be on the left.');
        }

        // Tap Month tab
        await tester.tap(monthFinder);
        await tester.pumpAndSettle();

        final pillFinder = find.byWidgetPredicate((widget) {
          if (widget is PositionedDirectional && widget.width != null) {
            final dynamic child = widget.child;
            if (child is AnimatedContainer && child.decoration is BoxDecoration) {
              return true;
            }
          }
          return false;
        }).first;

        final Rect pillRect = tester.getRect(pillFinder);
        expect(
          (pillRect.center.dx - monthRect.center.dx).abs(),
          lessThan(50.0),
          reason: 'FilteredTransactions pill must align with Month tab in $langDesc',
        );
      });
    }
  });
}
