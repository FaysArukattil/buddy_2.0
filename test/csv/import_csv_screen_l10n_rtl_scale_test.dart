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
        '[$code @ 2.0x] Hero, Status cards, Fix Everything, Grouped Unknown Type & All-Transactions list render without overflow or truncation',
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

          // 1. Status cards render cleanly without truncation or overflow at 2.0x scale
          final readyCard = find.byKey(const ValueKey('status_card_ready'));
          final attentionCard = find.byKey(const ValueKey('status_card_attention'));
          final skippedCard = find.byKey(const ValueKey('status_card_skipped'));
          expect(readyCard, findsOneWidget);
          expect(attentionCard, findsOneWidget);
          expect(skippedCard, findsOneWidget);
          if (isRtl) {
            expect(
              tester.getRect(readyCard).left,
              greaterThan(tester.getRect(attentionCard).left),
              reason: 'In RTL, first status card in Wrap starts on the right',
            );
          }
          _assertSubtreeNoTruncationAndFloor(
            tester,
            readyCard,
            contextLabel: '$code statusCardReady @ 2.0x',
          );
          _assertSubtreeNoTruncationAndFloor(
            tester,
            attentionCard,
            contextLabel: '$code statusCardAttention @ 2.0x',
          );

          // 2. Fix everything button uses AdaptiveLabel with zero ellipsis/overflow
          final fixAllBtn = find.byKey(const ValueKey('fix_everything_button'));
          await tester.ensureVisible(fixAllBtn);
          await tester.pumpAndSettle();
          expect(fixAllBtn, findsOneWidget);
          expect(
            find.descendant(of: fixAllBtn, matching: find.byType(AdaptiveLabel)),
            findsOneWidget,
          );
          _assertSubtreeNoTruncationAndFloor(
            tester,
            fixAllBtn,
            contextLabel: '$code fixAllBtn @ 2.0x',
          );

          // 3. Unknown type group card buttons
          final unknownGroup = find.byKey(const ValueKey('issue_group_unknownType'));
          await tester.ensureVisible(unknownGroup);
          await tester.pumpAndSettle();
          expect(unknownGroup, findsOneWidget);
          _assertSubtreeNoTruncationAndFloor(
            tester,
            unknownGroup,
            contextLabel: '$code unknownTypeGroup @ 2.0x',
          );

          // 4. Tap Skipped card -> opens virtualized All Transactions list (Skipped filter)
          await tester.ensureVisible(skippedCard);
          await tester.pumpAndSettle();
          await tester.tap(skippedCard);
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
          final allScreen = find.byKey(const ValueKey('see_all_transactions_screen'));
          expect(allScreen, findsOneWidget);
          _assertSubtreeNoTruncationAndFloor(
            tester,
            allScreen,
            contextLabel: '$code allTxScreen @ 2.0x',
            skipUserDataNotes: true,
          );
          await tester.tap(find.byIcon(Icons.arrow_back_rounded));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        },
      );

      testWidgets(
        '[$code @ 2.0x] Unclosed-quote issue card renders without overflow or truncation',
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

          final groupFinder = find.byKey(const ValueKey('issue_group_unclosedQuote'));
          expect(groupFinder, findsOneWidget);
          _assertSubtreeNoTruncationAndFloor(
            tester,
            groupFinder,
            contextLabel: '$code unclosedQuoteGroup @ 2.0x',
          );
        },
      );
    }
  });
}
