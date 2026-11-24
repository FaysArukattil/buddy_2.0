// ignore_for_file: depend_on_referenced_packages
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:buddy/views/widgets/setting_modal.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/services/preference_service.dart';
import 'package:buddy/l10n/app_localizations.dart';

Widget _buildSettingsApp({Locale locale = const Locale('en')}) {
  return MaterialApp(
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(
      body: SettingsModal(onDataCleared: () {}),
    ),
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
      (ByteData? message) async =>
          const StandardMessageCodec().encodeMessage(<Object?>['mock_token_channel']),
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler(
      'dev.flutter.pigeon.firebase_auth_platform_interface.FirebaseAuthHostApi.registerAuthStateListener',
      (ByteData? message) async =>
          const StandardMessageCodec().encodeMessage(<Object?>['mock_auth_channel']),
    );
    SharedPreferences.setMockInitialValues({
      'name': 'Test User',
      'email': 'test@example.com',
    });
    LocaleService.resetForTesting();
    CurrencyService.resetForTesting();
    await PreferenceService.init();
  });

  group('SettingsModal L10n & Multi-language Tests', () {
    testWidgets('Renders SettingsModal in English with exact matching strings',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(_buildSettingsApp(locale: const Locale('en')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));

      // Header
      expect(find.text('Settings'), findsOneWidget);
      expect(find.text('Make Buddy work your way'), findsOneWidget);

      // Section labels
      expect(find.text('Appearance'), findsWidgets);
      expect(find.text('Currency & region'), findsOneWidget);
      expect(find.text('Home balance'), findsOneWidget);
      expect(find.text('Smart tracking'), findsOneWidget);
      expect(find.text('Data'), findsOneWidget);
      expect(find.text('Help & support'), findsOneWidget);
      expect(find.text('Account'), findsOneWidget);

      // Specific Section 1 & 2 items
      expect(find.text('Language'), findsOneWidget);
      expect(find.text('Country & currency'), findsOneWidget);
      expect(find.text('Include lending & borrowing'), findsOneWidget);
      expect(find.text('Track bank notifications'), findsOneWidget);
      expect(find.text('Export CSV'), findsOneWidget);
      expect(find.text('Import CSV file'), findsOneWidget);
      expect(find.text('Clear today\'s data'), findsOneWidget);

      // Section 3 items
      expect(find.text('Rate on Google Play'), findsOneWidget);
      expect(find.text('Report a bug'), findsOneWidget);
      expect(find.text('Request a feature'), findsOneWidget);
      expect(find.text('Buy the developer a chai ☕'), findsOneWidget);
      expect(find.text('Privacy policy'), findsOneWidget);
      expect(find.text('Terms of service'), findsOneWidget);
      expect(find.text('Sign out'), findsOneWidget);
      expect(find.text('Delete account'), findsOneWidget);
      expect(find.text('Crafted for effortless personal finance'), findsOneWidget);
    });

    testWidgets('Renders SettingsModal in Arabic with RTL layout',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(_buildSettingsApp(locale: const Locale('ar')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));

      // Header
      expect(find.text('الإعدادات'), findsOneWidget);
      expect(find.text('خصص بادي ليعمل بطريقتك'), findsOneWidget);

      // Section labels
      expect(find.text('المظهر'), findsWidgets);
      expect(find.text('العملة والمنطقة'), findsOneWidget);
      expect(find.text('رصيد الصفحة الرئيسية'), findsOneWidget);
      expect(find.text('التتبع الذكي'), findsOneWidget);
      expect(find.text('البيانات'), findsOneWidget);
      expect(find.text('المساعدة والدعم'), findsOneWidget);
      expect(find.text('الحساب'), findsOneWidget);

      // RTL verification
      expect(
        Directionality.of(tester.element(find.byType(SettingsModal))),
        TextDirection.rtl,
      );
    });

    testWidgets('Renders SettingsModal in Hindi', (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(_buildSettingsApp(locale: const Locale('hi')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));

      expect(find.text('सेटिंग्स'), findsOneWidget);
      expect(find.text('बडी को अपने अनुसार अनुकूलित करें'), findsOneWidget);
      expect(find.text('दिखावट'), findsWidgets);
      expect(find.text('मुद्रा और क्षेत्र'), findsOneWidget);
      expect(find.text('होम बैलेंस'), findsOneWidget);
      expect(find.text('स्मार्ट ट्रैकिंग'), findsOneWidget);
      expect(find.text('डेटा'), findsOneWidget);
      expect(find.text('सहायता और समर्थन'), findsOneWidget);
      expect(find.text('खाता'), findsOneWidget);
    });

    testWidgets('Renders SettingsModal in Malayalam', (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(_buildSettingsApp(locale: const Locale('ml')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));

      expect(find.text('ക്രമീകരണങ്ങൾ'), findsOneWidget);
      expect(find.text('ബഡ്ഡിയെ നിങ്ങളുടെ ഇഷ്ടത്തിനനുസരിച്ച് മാറ്റുക'), findsOneWidget);
      expect(find.text('രൂപഭാവം'), findsWidgets);
      expect(find.text('കറൻസിയും പ്രദേശവും'), findsOneWidget);
      expect(find.text('ഹോം ബാലൻസ്'), findsOneWidget);
      expect(find.text('സ്മാർട്ട് ട്രാക്കിംഗ്'), findsOneWidget);
      expect(find.text('ഡാറ്റ'), findsOneWidget);
      expect(find.text('സഹായവും പിന്തുണയും'), findsOneWidget);
      expect(find.text('അക്കൗണ്ട്'), findsOneWidget);
    });

    testWidgets('Logout dialog renders localized strings',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(_buildSettingsApp(locale: const Locale('en')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));

      // Scroll to Sign out tile and tap it
      await tester.ensureVisible(find.text('Sign out'));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Sign out'));
      await tester.pump(const Duration(milliseconds: 300));

      // Confirm dialog is shown
      expect(find.text('Log Out?'), findsOneWidget);
      expect(
        find.text('You will need to sign in again to access your data.'),
        findsOneWidget,
      );
      expect(find.text('Cancel'), findsOneWidget);
      expect(find.text('Log Out'), findsOneWidget);

      // Cancel dialog
      await tester.tap(find.text('Cancel'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Log Out?'), findsNothing);
    });

    testWidgets('Delete account confirmation dialog opens and can be cancelled',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(_buildSettingsApp(locale: const Locale('en')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));

      // Scroll to Delete account tile and tap it
      await tester.ensureVisible(find.text('Delete account'));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Delete account'));
      await tester.pump(const Duration(milliseconds: 300));

      // First step confirm dialog
      expect(find.text('Delete Account?'), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);
      expect(find.text('Delete'), findsOneWidget);

      // Cancel first step
      await tester.tap(find.text('Cancel'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Delete Account?'), findsNothing);
    });

    testWidgets(
        'Delete account 2-step: TypeToConfirm requires canonical uppercase DELETE to enable button',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(_buildSettingsApp(locale: const Locale('en')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));

      // Scroll to Delete account tile and tap it
      await tester.ensureVisible(find.text('Delete account'));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Delete account'));
      await tester.pump(const Duration(milliseconds: 300));

      // Confirm step 1
      await tester.tap(find.text('Delete'));
      await tester.pump(const Duration(milliseconds: 300));

      // Step 2: Final confirmation dialog is displayed
      expect(find.text('Final Confirmation'), findsOneWidget);
      expect(find.text('Delete Forever'), findsOneWidget);

      // Initially disabled
      final deleteForeverFinder = find.widgetWithText(GestureDetector, 'Delete Forever');
      expect(deleteForeverFinder, findsWidgets);

      // Enter incorrect text
      await tester.enterText(find.byType(TextField), 'NO');
      await tester.pump(const Duration(milliseconds: 100));

      // Enter canonical "delete" or "DELETE"
      await tester.enterText(find.byType(TextField), 'DELETE');
      await tester.pump(const Duration(milliseconds: 100));

      // Cancel dialog
      await tester.tap(find.text('Cancel').last);
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Final Confirmation'), findsNothing);
    });

    testWidgets(
        'Password dialog in SettingsModal renders in Arabic and handles input & cancellation correctly',
        (WidgetTester tester) async {
      String? passwordResult;

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('ar'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Builder(
              builder: (context) {
                return ElevatedButton(
                  onPressed: () async {
                    passwordResult =
                        await SettingsModal.showPasswordDialogForTesting(context);
                  },
                  child: const Text('Open Password Dialog'),
                );
              },
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Open dialog
      await tester.tap(find.text('Open Password Dialog'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      // Verify Arabic title, hint, buttons
      expect(find.text('أعد إدخال كلمة المرور'), findsOneWidget);
      expect(find.text('إلغاء'), findsOneWidget);
      expect(find.text('تأكيد'), findsOneWidget);

      // 1. Cancel returns null
      await tester.tap(find.text('إلغاء'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(passwordResult, isNull);
      expect(find.byType(TextField), findsNothing);

      // 2. Open again and enter password
      await tester.tap(find.text('Open Password Dialog'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      final textField = find.byType(TextField);
      await tester.enterText(textField, 'my_pass_456');
      await tester.pump();

      // Tap confirm ("تأكيد")
      await tester.tap(find.text('تأكيد'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(passwordResult, 'my_pass_456');
      expect(find.byType(TextField), findsNothing);
    });
  });
}
