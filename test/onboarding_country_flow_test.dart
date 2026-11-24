// ignore_for_file: depend_on_referenced_packages
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:buddy/features/onboarding/onboarding_screen.dart';
import 'package:buddy/views/screens/onboarding/splashscreen/splash_screen.dart';
import 'package:buddy/views/screens/onboarding/login_screen.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/services/preference_service.dart';
import 'package:buddy/l10n/app_localizations.dart';

Widget _buildTestApp({
  int initialPage = 0,
  bool? isExistingUser,
}) {
  return ValueListenableBuilder<Locale>(
    valueListenable: LocaleService.localeNotifier,
    builder: (context, locale, _) {
      return MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: OnboardingScreen(
          initialPage: initialPage,
          isExistingUser: isExistingUser,
        ),
      );
    },
  );
}

Widget _buildSplashApp() {
  return ValueListenableBuilder<Locale>(
    valueListenable: LocaleService.localeNotifier,
    builder: (context, locale, _) {
      return MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const SplashScreen(),
      );
    },
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setupFirebaseCoreMocks();

  setUpAll(() async {
    await Firebase.initializeApp();
  });

  setUp(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler(
      'dev.flutter.pigeon.firebase_auth_platform_interface.FirebaseAuthHostApi.registerIdTokenListener',
      (ByteData? message) async => const StandardMessageCodec().encodeMessage(<Object?>['mock_token_channel']),
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler(
      'dev.flutter.pigeon.firebase_auth_platform_interface.FirebaseAuthHostApi.registerAuthStateListener',
      (ByteData? message) async => const StandardMessageCodec().encodeMessage(<Object?>['mock_auth_channel']),
    );
    SharedPreferences.setMockInitialValues({});
    PreferenceService.setHasSeenOnboarding(false);
    LocaleService.resetForTesting();
    CurrencyService.resetForTesting();
  });

  group('Onboarding Flow — Step 0: Language Selection Tests (Phase 3)', () {
    testWidgets('Step 0 displays Language Selection first with enabled languages (en, ar)',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildTestApp());
      await tester.pump(const Duration(milliseconds: 500));

      // Step 0 Headline & Subtitle
      expect(find.text('Choose language'), findsOneWidget);
      expect(find.text('You can change this anytime in Settings.'), findsOneWidget);

      // Enabled languages check (native names + English names)
      expect(find.text('English'), findsWidgets);
      expect(find.text('العربية'), findsOneWidget);
      // All 21 languages are currently enabled in the test registry (Item 10)
      expect(find.text('हिन्दी'), findsOneWidget);
      expect(find.text('മലയാളം'), findsOneWidget);

      // Default language is English
      expect(LocaleService.currentCode, 'en');

      // "Continue" button is present
      expect(find.text('Continue'), findsOneWidget);
    });

    testWidgets('Tapping a language switches locale immediately live',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildTestApp());
      await tester.pump(const Duration(milliseconds: 500));

      // Tap Arabic option
      final arabicOption = find.text('العربية');
      expect(arabicOption, findsOneWidget);
      await tester.tap(arabicOption);
      await tester.pump(const Duration(milliseconds: 300));

      // Verify LocaleService updated immediately
      expect(LocaleService.currentCode, 'ar');
      expect(LocaleService.hasExplicitlySelectedLanguage, isTrue);

      // UI switches to Arabic live (e.g. title becomes "اختر اللغة")
      expect(find.text('اختر اللغة'), findsOneWidget);
      expect(find.text('متابعة'), findsOneWidget);
    });

    testWidgets('Tapping Continue on Step 0 advances to Step 1 (Country Selection)',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildTestApp());
      await tester.pump(const Duration(milliseconds: 500));

      // Advance from Step 0 to Step 1
      final continueBtn = find.text('Continue').first;
      await tester.tap(continueBtn);
      await tester.pump(const Duration(milliseconds: 600));

      // Now on Step 1: Country Selection
      expect(find.textContaining('Where are you based?'), findsOneWidget);
      expect(find.textContaining('Choose your currency'), findsOneWidget);
      expect(
        find.textContaining('Search 195+ countries or currencies...'),
        findsOneWidget,
      );
    });
  });

  group('Existing User Gating Tests (Task 3.3)', () {
    testWidgets('Existing user (has_seen_onboarding = true) bypasses Step 0 to Step 1',
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({'has_seen_onboarding': true});
      PreferenceService.setHasSeenOnboarding(true);

      await tester.pumpWidget(_buildTestApp());
      await tester.pump(const Duration(milliseconds: 500));

      // Language step (Step 0) is NEVER shown; shows Country step (Step 1)
      expect(find.text('Choose language'), findsNothing);
      expect(find.textContaining('Where are you based?'), findsOneWidget);

      // Stays on English
      expect(LocaleService.currentCode, 'en');
    });

    testWidgets('Existing user (isExistingUser: true) starts directly on Step 1',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildTestApp(isExistingUser: true));
      await tester.pump(const Duration(milliseconds: 500));

      // Step 0 bypassed
      expect(find.text('Choose language'), findsNothing);
      expect(find.textContaining('Where are you based?'), findsOneWidget);
      expect(LocaleService.currentCode, 'en');
    });

    testWidgets('Existing user with has_explicitly_selected_language skips Step 0',
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({
        'has_explicitly_selected_language': true,
      });
      LocaleService.setHasExplicitlySelectedLanguageForTesting(true);

      await tester.pumpWidget(_buildTestApp());
      await tester.pump(const Duration(milliseconds: 500));

      // Language step (Step 0) is bypassed
      expect(find.text('Choose language'), findsNothing);
      expect(find.textContaining('Where are you based?'), findsOneWidget);
    });

    testWidgets(
        'Live v17.5.1 user prefs state (has_seen_onboarding, is_logged_in, country_code) skips Step 0',
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({
        'has_seen_onboarding': true,
        'is_logged_in': true,
        'isGuest': false,
        'userId': 'legacy_user_123',
        'name': 'Existing User',
        'email': 'existing@buddy.app',
        'country_code': 'IN',
        'currency_code': 'INR',
        'locale_code': 'en_IN',
        'currency_symbol': '₹',
        'has_explicitly_selected_country': true,
        'include_debts_in_balance': true,
        'home_balance_view_mode': 0,
        'auto_detect_transactions': true,
      });
      // Initialize core services as a real 17.5.1 app launch does
      await PreferenceService.init();
      await CurrencyService.initialize();
      await LocaleService.initialize();

      await tester.pumpWidget(_buildTestApp());
      await tester.pump(const Duration(milliseconds: 500));

      // Step 0 (Language selection) is strictly skipped
      expect(find.text('Choose language'), findsNothing);
      expect(find.textContaining('Where are you based?'), findsOneWidget);

      // Language remains English default
      expect(LocaleService.currentCode, 'en');
    });

    testWidgets(
        'SplashScreen full navigation: 17.5.1 user (has_seen_onboarding = true) does NOT show OnboardingScreen or Step 0, and lands on Login/Auth flow',
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({
        'has_seen_onboarding': true,
        'is_logged_in': false,
        'country_code': 'IN',
        'currency_code': 'INR',
        'locale_code': 'en_IN',
      });
      await PreferenceService.init();

      await tester.pumpWidget(_buildSplashApp());
      // Advance past splash animation (1100ms) and page transition (300ms)
      await tester.pump(const Duration(milliseconds: 1200));
      await tester.pump(const Duration(milliseconds: 600));

      // OnboardingScreen and Step 0 language title are strictly NOT shown
      expect(find.byType(OnboardingScreen), findsNothing);
      expect(find.text('Choose language'), findsNothing);

      // App lands on Login flow
      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets(
        'SplashScreen full navigation: fresh install (empty prefs) DOES show OnboardingScreen and Step 0 (Choose language)',
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({});
      await PreferenceService.init();

      await tester.pumpWidget(_buildSplashApp());
      // Advance past splash animation (1100ms) and page transition (300ms)
      await tester.pump(const Duration(milliseconds: 1200));
      await tester.pump(const Duration(milliseconds: 600));

      // OnboardingScreen and Step 0 language title ARE shown
      expect(find.byType(OnboardingScreen), findsOneWidget);
      expect(find.text('Choose language'), findsOneWidget);

      // Does not land on LoginScreen
      expect(find.byType(LoginScreen), findsNothing);
    });
  });

  group('Step 1: Country & Currency Selection Tests', () {
    testWidgets('Step 1 displays Country Selection with search & popular chips',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildTestApp(initialPage: 1));
      await tester.pump(const Duration(milliseconds: 500));

      // Step 1 Headline & Subtitle check
      expect(find.textContaining('Where are you based?'), findsOneWidget);
      expect(find.textContaining('Choose your currency'), findsOneWidget);

      // Search bar hint check
      expect(
        find.textContaining('Search 195+ countries or currencies...'),
        findsOneWidget,
      );

      // Popular chips check (e.g., India, UAE, USA)
      expect(find.text('India'), findsWidgets);
      expect(find.text('UAE'), findsOneWidget);
      expect(find.text('USA'), findsOneWidget);

      // "Continue" button is present
      expect(find.text('Continue'), findsWidgets);
    });

    testWidgets('Selecting a country via chip updates CurrencyService immediately',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildTestApp(initialPage: 1));
      await tester.pump(const Duration(milliseconds: 500));

      // Tap the UAE chip
      final uaeChip = find.text('UAE');
      expect(uaeChip, findsOneWidget);
      await tester.tap(uaeChip);
      await tester.pump(const Duration(milliseconds: 300));

      // Verify CurrencyService reflects AED
      expect(CurrencyService.countryCode, 'AE');
      expect(CurrencyService.currencyCode, 'AED');
      expect(CurrencyService.symbol, 'AED');

      // The live preview card or tuned message should mention UAE
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is Text &&
              (w.data?.contains('UAE') == true ||
                  w.data?.contains('United Arab Emirates') == true),
        ),
        findsWidgets,
      );
    });

    testWidgets('Search input filters country list without crashing',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildTestApp(initialPage: 1));
      await tester.pump(const Duration(milliseconds: 500));

      // Find search TextField
      final searchField = find.byType(TextField);
      expect(searchField, findsOneWidget);

      // Enter search query "Japan"
      await tester.enterText(searchField, 'Japan');
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('Japan'), findsWidgets);

      // Tap on Japan item in the list
      await tester.tap(find.text('Japan').last);
      await tester.pump(const Duration(milliseconds: 300));

      expect(CurrencyService.countryCode, 'JP');
      expect(CurrencyService.currencyCode, 'JPY');
      expect(CurrencyService.symbol, '¥');
    });

    testWidgets('Tapping search field maintains focus without unmounting or closing keyboard',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildTestApp(initialPage: 1));
      await tester.pump(const Duration(milliseconds: 500));

      final searchField = find.byType(TextField);
      expect(searchField, findsOneWidget);

      // Tap to focus
      await tester.tap(searchField);
      await tester.pump(const Duration(milliseconds: 100));

      // Verify focus is acquired and remains on TextField
      final textFieldWidget = tester.widget<TextField>(searchField);
      expect(textFieldWidget.focusNode?.hasFocus, isTrue);

      // Simulate keyboard insets appearing (viewInsets.bottom > 0)
      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      await tester.pump(const Duration(milliseconds: 200));

      // Verify searchField is still mounted and STILL HAS FOCUS
      expect(find.byType(TextField), findsOneWidget);
      expect(textFieldWidget.focusNode?.hasFocus, isTrue);

      // Reset insets
      tester.view.resetViewInsets();
    });

    testWidgets('Search query "usa" displays United States in filtered country list',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildTestApp(initialPage: 1));
      await tester.pump(const Duration(milliseconds: 500));

      final searchField = find.byType(TextField);
      expect(searchField, findsOneWidget);

      // Search "usa"
      await tester.enterText(searchField, 'usa');
      await tester.pump(const Duration(milliseconds: 300));

      // United States should appear in the filtered list
      expect(find.text('United States'), findsOneWidget);

      // Tap United States
      await tester.tap(find.text('United States'));
      await tester.pump(const Duration(milliseconds: 300));

      expect(CurrencyService.countryCode, 'US');
      expect(CurrencyService.currencyCode, 'USD');
      expect(CurrencyService.symbol, '\$');
    });
  });

  group('Downstream Stages (Steps 2, 3, 4)', () {
    testWidgets('Step 2 auto-log preview adapts to selected country',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildTestApp(initialPage: 1));
      await tester.pump(const Duration(milliseconds: 500));

      // Select USA
      final usaChip = find.text('USA');
      await tester.tap(usaChip);
      await tester.pump(const Duration(milliseconds: 300));

      // Tap Continue to go to Step 2
      final continueBtn = find.text('Continue').first;
      await tester.tap(continueBtn);
      await tester.pump(const Duration(milliseconds: 600));

      // Step 2: "Your spending logs itself."
      expect(find.textContaining('Your spending'), findsOneWidget);
      expect(find.textContaining('logs itself'), findsOneWidget);

      // Should display USD formatted transaction alert
      expect(find.textContaining('Trader Joe\'s'), findsWidgets);
      expect(find.textContaining('\$'), findsWidgets);
    });

    testWidgets('Step 4 Pro Hub displays selected country currency symbol and CTA',
        (WidgetTester tester) async {
      await tester.pumpWidget(_buildTestApp(initialPage: 1));
      await tester.pump(const Duration(milliseconds: 500));

      // Select UK (GB)
      final ukChip = find.text('UK');
      await tester.tap(ukChip);
      await tester.pump(const Duration(milliseconds: 300));

      // Advance through steps to Step 4:
      // Step 1 -> Step 2
      await tester.tap(find.text('Continue').first, warnIfMissed: false);
      await tester.pump(const Duration(milliseconds: 600));

      // Step 2 -> Step 3
      await tester.tap(find.text('Continue').first, warnIfMissed: false);
      await tester.pump(const Duration(milliseconds: 600));

      // Step 3 -> Step 4
      await tester.tap(find.text('Continue').first, warnIfMissed: false);
      await tester.pump(const Duration(milliseconds: 600));

      // Step 4: Pro tools hub
      expect(find.textContaining('Every pro tool.'), findsOneWidget);
      expect(find.textContaining('£0 forever.'), findsOneWidget);

      // Zero pill should display £0 / forever
      expect(find.text('£0 / forever'), findsOneWidget);

      // CTA should be conversion button
      expect(find.text('Start tracking free'), findsOneWidget);
    });
  });

  group('Responsive & Orientation Tests', () {
    testWidgets('Horizontal landscape mode renders Step 0 (Language) without overflow',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(800, 390);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_buildTestApp(initialPage: 0));
      await tester.pump(const Duration(milliseconds: 500));

      // In landscape, check title renders cleanly
      expect(find.text('Choose language'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('Horizontal landscape mode renders Step 1 (Country) without overflow',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(800, 390);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_buildTestApp(initialPage: 1));
      await tester.pump(const Duration(milliseconds: 500));

      // In landscape, check title and search bar render cleanly
      expect(find.textContaining('Where are you based?'), findsOneWidget);
      expect(find.byType(TextField), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('Horizontal landscape mode renders Steps 2, 3, and 4 without overflow',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(780, 360);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_buildTestApp(initialPage: 1));
      await tester.pump(const Duration(milliseconds: 500));

      // Advance to Step 2
      await tester.tap(find.text('Continue').first, warnIfMissed: false);
      await tester.pump(const Duration(milliseconds: 600));
      expect(find.textContaining('Your spending'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Advance to Step 3
      await tester.tap(find.text('Continue').first, warnIfMissed: false);
      await tester.pump(const Duration(milliseconds: 600));
      expect(find.textContaining('We never read'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Advance to Step 4
      await tester.tap(find.text('Continue').first, warnIfMissed: false);
      await tester.pump(const Duration(milliseconds: 600));
      expect(find.textContaining('Every pro tool.'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
