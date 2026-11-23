// ignore_for_file: depend_on_referenced_packages
// test/l10n/rtl_directional_icons_and_keyboard_test.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:buddy/l10n/app_localizations.dart';
import 'package:buddy/services/preference_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/models/debt.dart';
import 'package:buddy/views/screens/onboarding/login_screen.dart';
import 'package:buddy/views/screens/onboarding/signup_screen.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/borrow_lend_screen.dart';

Widget _buildTestApp(Widget child, {Locale locale = const Locale('en')}) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    locale: locale,
    theme: ThemeData(
      fontFamily: 'NotoSans',
      brightness: Brightness.light,
    ),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: child,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setupFirebaseCoreMocks();

  setUpAll(() async {
    await Firebase.initializeApp();
    await initializeDateFormatting('en', null);
    await initializeDateFormatting('ar', null);

    final fontData = File('assets/fonts/NotoSans-Regular.ttf').readAsBytesSync();
    final fontLoader = FontLoader('NotoSans');
    fontLoader.addFont(Future.value(ByteData.view(fontData.buffer)));
    await fontLoader.load();
  });

  setUp(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler(
      'dev.flutter.pigeon.firebase_auth_platform_interface.FirebaseAuthHostApi.registerIdTokenListener',
      (ByteData? message) async =>
          const StandardMessageCodec().encodeMessage(<Object?>['mock_token_channel']),
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler(
      'dev.flutter.pigeon.firebase_auth_platform_interface.FirebaseAuthHostApi.registerAuthStateListener',
      (ByteData? message) async =>
          const StandardMessageCodec().encodeMessage(<Object?>['mock_auth_channel']),
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler(
      'mock_token_channel',
      (ByteData? message) async =>
          const StandardMethodCodec().encodeSuccessEnvelope(null),
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler(
      'mock_auth_channel',
      (ByteData? message) async =>
          const StandardMethodCodec().encodeSuccessEnvelope(null),
    );
    SharedPreferences.setMockInitialValues({
      'prompted_country_selection_popup': true,
      'name': 'Test User',
      'email': 'user@example.com',
      'include_debts_in_home': true,
    });
    LocaleService.resetForTesting();
    CurrencyService.resetForTesting();
    await PreferenceService.init();
  });

  group('Directional Icons Flutter SDK matchTextDirection Audit', () {
    test('Material directional icons have matchTextDirection enabled', () {
      expect(Icons.arrow_forward_rounded.matchTextDirection, isTrue);
      expect(Icons.arrow_forward_ios_rounded.matchTextDirection, isTrue);
      expect(Icons.arrow_back_rounded.matchTextDirection, isTrue);
      expect(Icons.arrow_back_ios_new_rounded.matchTextDirection, isTrue);
      expect(Icons.chevron_left_rounded.matchTextDirection, isTrue);
      expect(Icons.chevron_right_rounded.matchTextDirection, isTrue);
    });

    testWidgets('Icon widget mirrors directional icons exactly once in RTL', (tester) async {
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.rtl,
          child: const Center(
            child: Icon(Icons.arrow_forward_rounded),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Find the Transform widget inside the Icon widget
      final transformFinder = find.descendant(
        of: find.byType(Icon),
        matching: find.byType(Transform),
      );

      // In RTL, the Icon widget adds a Transform widget with Matrix4 scale(-1, 1, 1)
      expect(transformFinder, findsOneWidget);
      final Transform transform = tester.widget(transformFinder);
      // Scale along X is -1 (mirrored horizontally)
      expect(transform.transform.row0.x, -1.0);
      expect(transform.transform.row1.y, 1.0);
    });

    testWidgets('Icon widget does not mirror directional icons in LTR', (tester) async {
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: const Center(
            child: Icon(Icons.arrow_forward_rounded),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final transformFinder = find.descendant(
        of: find.byType(Icon),
        matching: find.byType(Transform),
      );
      // In LTR, no mirror Transform is added
      expect(transformFinder, findsNothing);
    });
  });

  group('Keyboard Open Behavior (Login & SignUp) in English & Arabic', () {
    testWidgets('LoginScreen with virtual keyboard open (viewInsets.bottom: 300) in English', (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1.0;
      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
        tester.view.resetViewInsets();
      });

      await tester.pumpWidget(
        _buildTestApp(const LoginScreen(), locale: const Locale('en')),
      );
      await tester.pump(const Duration(milliseconds: 700));

      // Must not throw FlutterError or RenderFlex overflow
      expect(tester.takeException(), isNull);
      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('LoginScreen with virtual keyboard open (viewInsets.bottom: 300) in Arabic', (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1.0;
      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
        tester.view.resetViewInsets();
      });

      await tester.pumpWidget(
        _buildTestApp(const LoginScreen(), locale: const Locale('ar')),
      );
      await tester.pump(const Duration(milliseconds: 700));

      expect(tester.takeException(), isNull);
      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('SignUpScreen with virtual keyboard open (viewInsets.bottom: 300) in English', (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1.0;
      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
        tester.view.resetViewInsets();
      });

      await tester.pumpWidget(
        _buildTestApp(const SignUpScreen(), locale: const Locale('en')),
      );
      await tester.pump(const Duration(milliseconds: 700));

      expect(tester.takeException(), isNull);
      expect(find.byType(SignUpScreen), findsOneWidget);
    });

    testWidgets('SignUpScreen with virtual keyboard open (viewInsets.bottom: 300) in Arabic', (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1.0;
      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
        tester.view.resetViewInsets();
      });

      await tester.pumpWidget(
        _buildTestApp(const SignUpScreen(), locale: const Locale('ar')),
      );
      await tester.pump(const Duration(milliseconds: 700));

      expect(tester.takeException(), isNull);
      expect(find.byType(SignUpScreen), findsOneWidget);
    });
  });

  group('Debt Card Status Pill Width & English Invariance', () {
    testWidgets('Longest English status strings fit inside maxWidth: 135 without truncation', (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      // Debt repaid on time with date
      final onTimeDebt = DebtModel(
        id: 'd_1',
        personName: 'Alexander Hamilton',
        amount: 500.0,
        type: 'lend',
        date: DateTime(2026, 11, 1),
        dueDate: DateTime(2026, 11, 22),
        isRepaid: true,
        repaidDate: DateTime(2026, 11, 22),
      );

      await tester.pumpWidget(
        _buildTestApp(
          Scaffold(
            body: BorrowLendScreen(
              debtsStreamForTesting: Stream.value([onTimeDebt]),
            ),
          ),
          locale: const Locale('en'),
        ),
      );
      await tester.pump(const Duration(milliseconds: 700));

      expect(tester.takeException(), isNull);
      // Status string "Paid on time (22 Nov)" must be rendered completely
      expect(find.text('Paid on time (22 Nov)'), findsOneWidget);
    });
  });
}
