// ignore_for_file: depend_on_referenced_packages
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/test.dart';
import 'package:buddy/views/screens/bottomnavbarscreen/profile_screen.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/services/preference_service.dart';
import 'package:buddy/l10n/app_localizations.dart';

Widget _buildProfileApp({Locale locale = const Locale('en')}) {
  return MaterialApp(
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: const ProfileScreen(),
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
    SharedPreferences.setMockInitialValues({
      'name': 'Test User',
      'email': 'test@example.com',
      'member_since': '2024-01-01T00:00:00.000',
    });
    LocaleService.resetForTesting();
    CurrencyService.resetForTesting();
    await PreferenceService.init();
  });

  group('ProfileScreen L10n & RTL Tests', () {
    testWidgets('Renders ProfileScreen in English with exact matching strings',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(_buildProfileApp(locale: const Locale('en')));
      await tester.pumpAndSettle();

      // Section headers
      expect(find.text('Appearance'), findsOneWidget);
      expect(find.text('Help & support'), findsOneWidget);
      expect(find.text('Account'), findsOneWidget);

      // Support & feedback tiles
      expect(find.text('Rate us on Play Store'), findsOneWidget);
      expect(find.text('If you love Buddy, please leave a review'), findsOneWidget);
      expect(find.text('Report a bug'), findsOneWidget);
      expect(find.text('Request a feature'), findsOneWidget);
      expect(find.text('Buy me a chai'), findsOneWidget);
      expect(find.text('Privacy policy'), findsOneWidget);
      expect(find.text('Terms of service'), findsOneWidget);

      // Account tiles
      expect(find.text('Log out'), findsOneWidget);
      expect(find.text('Delete account'), findsOneWidget);
      expect(find.text('Permanently removes your data'), findsOneWidget);

      // Theme selector tabs
      expect(find.text('System'), findsOneWidget);
      expect(find.text('Light'), findsOneWidget);
      expect(find.text('Dark'), findsOneWidget);

      // Header balance & flow chips
      expect(find.text('Balance this month'), findsOneWidget);
      expect(find.text('Income'), findsOneWidget);
      expect(find.text('Expenses'), findsOneWidget);

      // Stats row
      expect(find.text('Top category'), findsOneWidget);
      expect(find.text('Saved'), findsOneWidget);
      expect(find.text('Transactions'), findsOneWidget);
    });

    testWidgets('Renders ProfileScreen in Arabic with RTL layout',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(_buildProfileApp(locale: const Locale('ar')));
      await tester.pumpAndSettle();

      // RTL layout check
      final BuildContext screenContext = tester.element(find.byType(ProfileScreen));
      expect(Directionality.of(screenContext), equals(TextDirection.rtl));

      // Section headers
      expect(find.text('المظهر'), findsOneWidget);
      expect(find.text('المساعدة والدعم'), findsOneWidget);
      expect(find.text('الحساب'), findsOneWidget);

      // Support tiles
      expect(find.text('قيمنا على متجر Play'), findsOneWidget);
      expect(find.text('إذا كنت تحب Buddy، يرجى كتابة مراجعة'), findsOneWidget);
      expect(find.text('الإبلاغ عن خطأ'), findsOneWidget);
      expect(find.text('طلب ميزة جديدة'), findsOneWidget);
      expect(find.text('اشترِ لي شاياً'), findsOneWidget);
      expect(find.text('سياسة الخصوصية'), findsOneWidget);
      expect(find.text('شروط الخدمة'), findsOneWidget);

      // Account tiles
      expect(find.text('تسجيل الخروج'), findsOneWidget);
      expect(find.text('حذف الحساب'), findsOneWidget);
      expect(find.text('يحذف جميع بياناتك بشكل دائم'), findsOneWidget);

      // Theme selector tabs
      expect(find.text('تلقائي'), findsOneWidget);
      expect(find.text('فاتح'), findsOneWidget);
      expect(find.text('داكن'), findsOneWidget);

      // Header balance & flow chips
      expect(find.text('رصيد هذا الشهر'), findsOneWidget);
      expect(find.text('الدخل'), findsOneWidget);
      expect(find.text('المصاريف'), findsOneWidget);

      // Stats row
      expect(find.text('الفئة الأكثر إنفاقاً'), findsOneWidget);
      expect(find.text('المدخرات'), findsOneWidget);
      expect(find.text('المعاملات'), findsOneWidget);
    });

    testWidgets('Renders ProfileScreen in Hindi with localized strings',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(_buildProfileApp(locale: const Locale('hi')));
      await tester.pumpAndSettle();

      // Section headers
      expect(find.text('दिखावट'), findsOneWidget);
      expect(find.text('सहायता और समर्थन'), findsOneWidget);
      expect(find.text('खाता'), findsOneWidget);

      // Support tiles
      expect(find.text('Play Store पर हमें रेटिंग दें'), findsOneWidget);
      expect(find.text('यदि आपको Buddy पसंद है, तो कृपया समीक्षा लिखें'), findsOneWidget);
      expect(find.text('बग की रिपोर्ट करें'), findsOneWidget);
      expect(find.text('सुविधा का अनुरोध करें'), findsOneWidget);
      expect(find.text('मुझे चाय पिलाएं'), findsOneWidget);
      expect(find.text('गोपनीयता नीति'), findsOneWidget);
      expect(find.text('सेवा की शर्तें'), findsOneWidget);

      // Account tiles
      expect(find.text('लॉग आउट करें'), findsOneWidget);
      expect(find.text('खाता हटाएं'), findsOneWidget);
      expect(find.text('स्थायी रूप से आपका डेटा हटा देता है'), findsOneWidget);

      // Theme selector tabs
      expect(find.text('सिस्टम'), findsOneWidget);
      expect(find.text('लाइट'), findsOneWidget);
      expect(find.text('डार्क'), findsOneWidget);

      // Header balance & flow chips
      expect(find.text('इस महीने का बैलेंस'), findsOneWidget);
      expect(find.text('आय'), findsOneWidget);
      expect(find.text('खर्च'), findsOneWidget);

      // Stats row
      expect(find.text('शीर्ष श्रेणी'), findsOneWidget);
      expect(find.text('सहेजा गया'), findsOneWidget);
      expect(find.text('लेनदेन'), findsOneWidget);
    });

    testWidgets('Renders ProfileScreen in Malayalam with localized strings',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(_buildProfileApp(locale: const Locale('ml')));
      await tester.pumpAndSettle();

      // Section headers
      expect(find.text('രൂപഭാവം'), findsOneWidget);
      expect(find.text('സഹായവും പിന്തുണയും'), findsOneWidget);
      expect(find.text('അക്കൗണ്ട്'), findsOneWidget);

      // Support tiles
      expect(find.text('Play Store-ൽ ഞങ്ങളെ റേറ്റുചെയ്യുക'), findsOneWidget);
      expect(find.text('നിങ്ങൾക്ക് Buddy ഇഷ്ടമാണെങ്കിൽ, ദയവായി ഒരു അവലോകനം നൽകുക'), findsOneWidget);
      expect(find.text('ഒരു ബഗ് റിപ്പോർട്ട് ചെയ്യുക'), findsOneWidget);
      expect(find.text('ഒരു ഫീച്ചർ അഭ്യർത്ഥിക്കുക'), findsOneWidget);
      expect(find.text('എനിക്ക് ചായ വാങ്ങി തരൂ'), findsOneWidget);
      expect(find.text('സ്വകാര്യതാ നയം'), findsOneWidget);
      expect(find.text('സേവന നിബന്ധനകൾ'), findsOneWidget);

      // Account tiles
      expect(find.text('ലോഗ് ഔട്ട്'), findsOneWidget);
      expect(find.text('അക്കൗണ്ട് ഇല്ലാതാക്കുക'), findsOneWidget);
      expect(find.text('നിങ്ങളുടെ ഡാറ്റ ശാശ്വതമായി നീക്കംചെയ്യുന്നു'), findsOneWidget);

      // Theme selector tabs
      expect(find.text('സിസ്റ്റം'), findsOneWidget);
      expect(find.text('ലൈറ്റ്'), findsOneWidget);
      expect(find.text('ഡാർക്ക്'), findsOneWidget);

      // Header balance & flow chips
      expect(find.text('ഈ മാസത്തെ ബാലൻസ്'), findsOneWidget);
      expect(find.text('വരുമാനം'), findsOneWidget);
      expect(find.text('ചെലവുകൾ'), findsOneWidget);

      // Stats row
      expect(find.text('പ്രധാന വിഭാഗം'), findsOneWidget);
      expect(find.text('സംരക്ഷിച്ചത്'), findsOneWidget);
      expect(find.text('ഇടപാടുകൾ'), findsOneWidget);
    });

    testWidgets(
        'Type-to-confirm dialog in Arabic requires canonical DELETE token and enables button only on match',
        (WidgetTester tester) async {
      bool? dialogResult;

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
                    dialogResult = await ProfileScreen.showTypeToConfirmDialogForTesting(context);
                  },
                  child: const Text('Open Dialog'),
                );
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Open dialog
      await tester.tap(find.text('Open Dialog'));
      await tester.pumpAndSettle();

      // Verify instruction displays canonical 'DELETE' token
      expect(find.text('DELETE'), findsOneWidget);

      // Verify confirm button text in Arabic
      final confirmBtnText = find.text('حذف كل شيء');
      expect(confirmBtnText, findsOneWidget);

      // 1. Enter wrong token in Arabic (e.g. "حذف")
      final textField = find.byType(TextField);
      await tester.enterText(textField, 'حذف');
      await tester.pump();

      // Tap confirm button -> should NOT dismiss because _isValid is false
      await tester.tap(confirmBtnText);
      await tester.pump(const Duration(milliseconds: 200));
      expect(dialogResult, isNull);
      expect(find.byType(TextField), findsOneWidget); // still open

      // 2. Enter random wrong text (e.g. "CONFIRM")
      await tester.enterText(textField, 'CONFIRM');
      await tester.pump();
      await tester.tap(confirmBtnText);
      await tester.pump(const Duration(milliseconds: 200));
      expect(dialogResult, isNull);
      expect(find.byType(TextField), findsOneWidget); // still open

      // 3. Enter lowercase canonical token "delete"
      await tester.enterText(textField, 'delete');
      await tester.pump();

      // Tap confirm button -> should now succeed and pop true
      await tester.tap(confirmBtnText);
      await tester.pumpAndSettle();

      expect(dialogResult, isTrue);
      expect(find.byType(TextField), findsNothing); // dialog closed
    });

    testWidgets(
        'Password dialog in ProfileScreen renders in Arabic and handles input & cancellation correctly',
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
                        await ProfileScreen.showPasswordDialogForTesting(context);
                  },
                  child: const Text('Open Password Dialog'),
                );
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Open dialog
      await tester.tap(find.text('Open Password Dialog'));
      await tester.pumpAndSettle();

      // Verify Arabic title, hint, buttons
      expect(find.text('تأكيد كلمة المرور'), findsOneWidget);
      expect(find.text('إلغاء'), findsOneWidget);
      expect(find.text('حذف الحساب'), findsOneWidget);

      // 1. Empty input rejection: tapping confirm with empty password keeps dialog open
      await tester.tap(find.text('حذف الحساب'));
      await tester.pump(const Duration(milliseconds: 200));
      expect(passwordResult, isNull);
      expect(find.byType(TextField), findsOneWidget);

      // 2. Cancel returns null
      await tester.tap(find.text('إلغاء'));
      await tester.pumpAndSettle();
      expect(passwordResult, isNull);
      expect(find.byType(TextField), findsNothing);

      // 3. Open again and enter valid password
      await tester.tap(find.text('Open Password Dialog'));
      await tester.pumpAndSettle();

      final textField = find.byType(TextField);
      await tester.enterText(textField, 'secret123');
      await tester.pump();

      // Tap confirm ("حذف الحساب")
      await tester.tap(find.text('حذف الحساب'));
      await tester.pumpAndSettle();

      expect(passwordResult, 'secret123');
      expect(find.byType(TextField), findsNothing);
    });
  });
}
