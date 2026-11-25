// test/csv/import_csv_screen_l10n_rtl_scale_test.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:buddy/l10n/app_localizations.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/views/screens/import_csv_screen.dart';
import 'package:buddy/views/widgets/adaptive_label.dart';

void _assertSubtreeNoTruncationAndFloor(
  WidgetTester tester,
  Finder rootFinder, {
  required String contextLabel,
  bool skipUserDataNotes = false,
}) {
  final descendants = find.descendant(
    of: rootFinder,
    matching: find.byType(RichText),
  );
  expect(descendants, findsWidgets, reason: 'Expected text inside $contextLabel');
  for (final element in descendants.evaluate()) {
    final renderObj = element.renderObject;
    if (renderObj is! RenderParagraph) continue;
    if (renderObj.size.width <= 0.01 || renderObj.size.height <= 0.01) continue;
    final plain = renderObj.text.toPlainText().trim();
    if (plain.isEmpty) continue;
    // User-data subtitles inside SkippedRowsSheet (CSV row previews/notes) carry
    // explicit `// ellipsis-ok: user data` annotations per Round 4 policy.
    if (skipUserDataNotes &&
        (plain.startsWith('[R') ||
            plain.startsWith('Total ') ||
            plain.startsWith('Date,') ||
            plain.contains(',,'))) {
      continue;
    }

    expect(
      renderObj.didExceedMaxLines,
      isFalse,
      reason: 'Text "$plain" truncated (didExceedMaxLines) in $contextLabel',
    );
    expect(
      renderObj.overflow,
      isNot(TextOverflow.ellipsis),
      reason: 'Text "$plain" uses TextOverflow.ellipsis in $contextLabel',
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    for (final fontName in [
      'NotoSans',
      'NotoSansMalayalam',
      'NotoSansArabic',
    ]) {
      final file = File('assets/fonts/$fontName-Regular.ttf');
      if (file.existsSync()) {
        final loader = FontLoader(fontName);
        loader.addFont(Future.value(ByteData.view(file.readAsBytesSync().buffer)));
        await loader.load();
      }
    }
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'user_country_code': 'IN',
      'user_currency_code': 'INR',
      'user_currency_symbol': '₹',
      'prompted_country_selection_popup': true,
    });
    LocaleService.resetForTesting();
    CurrencyService.resetForTesting();
  });

  final bytes01 = File(
    'test/csv/fixtures/edge_cases/01_main_edge_cases_buddy_format.csv',
  ).readAsBytesSync();
  final bytes13 = File(
    'test/csv/fixtures/edge_cases/13_unclosed_quote.csv',
  ).readAsBytesSync();

  const locales = [
    Locale('ar'),
    Locale('ml'),
    Locale('de'),
  ];

  group('Part 4: Round 4 & RTL @ 2.0x textScale on ImportCsvScreen new UI', () {
    for (final locale in locales) {
      final code = locale.languageCode;
      final isRtl = code == 'ar';
      final fontFamily = code == 'ar'
          ? 'NotoSansArabic'
          : (code == 'ml' ? 'NotoSansMalayalam' : 'NotoSans');

      testWidgets(
        '[$code @ 2.0x] Reconciliation, Skipped sheet, Bulk type & Save rejected render without overflow or truncation',
        (WidgetTester tester) async {
          tester.view.physicalSize = const Size(360 * 2, 800 * 2);
          tester.view.devicePixelRatio = 2.0;
          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });

          await tester.pumpWidget(
            MediaQuery(
              data: const MediaQueryData(
                size: Size(360, 800),
                devicePixelRatio: 2.0,
                textScaler: TextScaler.linear(2.0),
              ),
              child: MaterialApp(
                locale: locale,
                theme: ThemeData(fontFamily: fontFamily),
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                home: ImportCsvScreen(
                  key: ValueKey('edge_01_$code'),
                  rawBytes: bytes01,
                  fileName: '01_main_edge_cases_buddy_format.csv',
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          final l10n = await AppLocalizations.delegate.load(locale);

          // 1. Bulk unknown-type buttons (AdaptiveLabel, no ellipsis/overflow)
          final bulkExpenseBtn = find.byKey(const ValueKey('bulk_treat_expense_button'));
          final bulkIncomeBtn = find.byKey(const ValueKey('bulk_treat_income_button'));
          await tester.ensureVisible(bulkExpenseBtn);
          await tester.pumpAndSettle();
          expect(bulkExpenseBtn, findsOneWidget);
          expect(bulkIncomeBtn, findsOneWidget);
          expect(
            find.descendant(of: bulkExpenseBtn, matching: find.byType(AdaptiveLabel)),
            findsOneWidget,
          );
          expect(
            find.descendant(of: bulkIncomeBtn, matching: find.byType(AdaptiveLabel)),
            findsOneWidget,
          );
          _assertSubtreeNoTruncationAndFloor(
            tester,
            bulkExpenseBtn,
            contextLabel: '$code bulkExpenseBtn @ 2.0x',
          );
          _assertSubtreeNoTruncationAndFloor(
            tester,
            bulkIncomeBtn,
            contextLabel: '$code bulkIncomeBtn @ 2.0x',
          );
          if (isRtl) {
            expect(
              tester.getRect(bulkExpenseBtn).left,
              greaterThan(tester.getRect(bulkIncomeBtn).left),
              reason: 'In RTL, first bulk button in Row sits on the right',
            );
          }

          // 2. Save rejected rows button
          final saveRejectedBtn = find.byKey(const ValueKey('save_rejected_rows_button'));
          await tester.ensureVisible(saveRejectedBtn);
          await tester.pumpAndSettle();
          expect(saveRejectedBtn, findsOneWidget);
          _assertSubtreeNoTruncationAndFloor(
            tester,
            saveRejectedBtn,
            contextLabel: '$code saveRejectedBtn @ 2.0x',
          );

          // 3. Reconciliation summary line & RTL check
          final recCard = find.byKey(const ValueKey('reconciliation_summary_card'));
          await tester.ensureVisible(recCard);
          await tester.pumpAndSettle();
          expect(recCard, findsOneWidget);
          expect(
            Directionality.of(tester.element(recCard)),
            isRtl ? TextDirection.rtl : TextDirection.ltr,
          );
          _assertSubtreeNoTruncationAndFloor(
            tester,
            recCard,
            contextLabel: '$code reconciliationCard @ 2.0x',
          );

          // 4. Tap to open Skipped Rows sheet and inspect localized rows
          await tester.tap(recCard);
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
          expect(find.text(l10n.csv_import_skipped_sheet_title(7)), findsOneWidget);
          expect(find.textContaining(l10n.csv_import_skipped_blank), findsWidgets);
          expect(find.textContaining(l10n.csv_import_skipped_summary), findsWidgets);
          expect(find.textContaining(l10n.csv_import_skipped_header), findsWidgets);
          final sheetFinder = find.byType(BottomSheet).last;
          final sheetListView = find.descendant(
            of: sheetFinder,
            matching: find.byType(ListView),
          );
          final sheetScrollable = find.descendant(
            of: sheetListView,
            matching: find.byType(Scrollable),
          ).first;
          await tester.scrollUntilVisible(
            find.textContaining(l10n.csv_import_skipped_transfer),
            120.0,
            scrollable: sheetScrollable,
          );
          await tester.pumpAndSettle();
          expect(find.textContaining(l10n.csv_import_skipped_transfer), findsWidgets);
          _assertSubtreeNoTruncationAndFloor(
            tester,
            sheetFinder,
            contextLabel: '$code skippedSheet @ 2.0x',
            skipUserDataNotes: true,
          );
          expect(
            tester.getRect(sheetFinder).height,
            greaterThan(0),
          );
          await tester.tap(find.byIcon(Icons.close));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        },
      );

      testWidgets(
        '[$code @ 2.0x] Unclosed-quote warning banner renders without overflow or truncation',
        (WidgetTester tester) async {
          tester.view.physicalSize = const Size(360 * 2, 800 * 2);
          tester.view.devicePixelRatio = 2.0;
          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });

          await tester.pumpWidget(
            MediaQuery(
              data: const MediaQueryData(
                size: Size(360, 800),
                devicePixelRatio: 2.0,
                textScaler: TextScaler.linear(2.0),
              ),
              child: MaterialApp(
                locale: locale,
                theme: ThemeData(fontFamily: fontFamily),
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                home: ImportCsvScreen(
                  key: ValueKey('edge_13_$code'),
                  rawBytes: bytes13,
                  fileName: '13_unclosed_quote.csv',
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);

          final l10n = await AppLocalizations.delegate.load(locale);
          final bannerFinder = find.byKey(const ValueKey('unclosed_quote_banner'));
          final bannerText = find.text(l10n.csv_import_unclosed_quote_banner);
          expect(bannerFinder, findsOneWidget);
          expect(bannerText, findsOneWidget);
          _assertSubtreeNoTruncationAndFloor(
            tester,
            bannerFinder,
            contextLabel: '$code unclosedQuoteBanner @ 2.0x',
          );
        },
      );
    }
  });
}
