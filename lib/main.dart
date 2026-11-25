import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:buddy/l10n/app_localizations.dart';
import 'package:buddy/l10n/supported_languages.dart';
import 'package:buddy/views/screens/onboarding/splashscreen/splash_screen.dart';
import 'package:buddy/utils/colors.dart';
import 'package:buddy/services/app_init_helper.dart';
import 'package:buddy/services/theme_service.dart';
import 'package:buddy/services/Network_services.dart';
import 'package:buddy/services/firestore_service.dart';
import 'package:buddy/services/preference_service.dart';
import 'package:buddy/services/update_service.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/views/screens/widget_add_modal_host.dart';
import 'firebase_options.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  debugPrint('🚀 APP: Starting instant frame-1 launch...');

  // Kick off essential services in background without delaying first frame render.
  // LocaleService.initialize() is part of _initCoreServices and loads from
  // SharedPreferences — a local disk read that completes before the first route
  // is built, since it runs inside initFuture which SplashScreen awaits.
  final initFuture = _initCoreServices();

  // Render UI immediately so splash screen shows instantly!
  runApp(MyApp(initFuture: initFuture));

  // Non-blocking: pre-warm date formatting data for supported locales.
  // Runs after the first frame to avoid any startup latency.
  WidgetsBinding.instance.addPostFrameCallback((_) {
    NetworkHelper.startMonitoring();
    _initDateFormatting();
  });
}

/// Pre-warm intl date symbol data for all supported locales.
/// Non-blocking — runs after the first frame is rendered.
/// If it fails it is non-fatal; DateFormat will fall back to en.
void _initDateFormatting() {
  for (final lang in supportedLanguages) {
    initializeDateFormattingCustom(lang.code).catchError((e) {
      debugPrint('⚠️ APP: initializeDateFormatting("${lang.code}") failed: $e');
    });
  }
}

/// Thin wrapper that calls [initializeDateFormatting] without the
/// data URL argument so it uses bundled data from the intl package.
Future<void> initializeDateFormattingCustom(String locale) async {
  // initializeDateFormatting() with no second argument uses bundled locale data.
  await initializeDateFormatting(locale, null);
}

/// Dedicated lightweight entrypoint for the pre-warmed widget engine.
/// Renders the Add Transaction modal bottom sheet with zero cold-start delay.
@pragma('vm:entry-point')
void widgetAddMain() {
  WidgetsFlutterBinding.ensureInitialized();
  debugPrint('⚡ WIDGET_ENTRY: Dedicated widget quick-add engine starting...');

  // Initialize core services needed for adding transactions
  final initFuture = _initCoreServices();

  runApp(WidgetAddApp(initFuture: initFuture));

  // Non-blocking date formatting pre-warm for widget engine too.
  WidgetsBinding.instance.addPostFrameCallback((_) {
    _initDateFormatting();
  });
}

class WidgetAddApp extends StatelessWidget {
  final Future<void>? initFuture;
  const WidgetAddApp({super.key, this.initFuture});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeService.themeModeNotifier,
      builder: (context, currentMode, child) {
        return ValueListenableBuilder<int>(
          valueListenable: CurrencyService.currencyNotifier,
          builder: (context, _, __) {
            return ValueListenableBuilder<Locale>(
              valueListenable: LocaleService.localeNotifier,
              builder: (context, locale, __) {
                return MaterialApp(
                  title: 'Buddy Quick Add',
                  debugShowCheckedModeBanner: false,
                  theme: AppTheme.lightTheme,
                  darkTheme: AppTheme.darkTheme,
                  themeMode: currentMode,
                  themeAnimationDuration: Duration.zero,
                  // ── Localization ──────────────────────────────────────────
                  locale: locale,
                  supportedLocales: supportedLocales,
                  localizationsDelegates: const [
                    AppLocalizations.delegate,
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],
                  home: WidgetAddModalHost(initFuture: initFuture),
                );
              },
            );
          },
        );
      },
    );
  }
}

Future<void> _initCoreServices() async {
  try {
    await Future.wait([
      ThemeService.initialize().catchError((e) {
        debugPrint('⚠️ APP: ThemeService init error: $e');
      }),
      PreferenceService.init().catchError((e) {
        debugPrint('⚠️ APP: PreferenceService init error: $e');
      }),
      CurrencyService.initialize().catchError((e) {
        debugPrint('⚠️ APP: CurrencyService init error: $e');
      }),
      LocaleService.initialize().catchError((e) {
        debugPrint('⚠️ APP: LocaleService init error: $e');
      }),
      Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      ).then((_) {
        // Enable offline persistence as soon as Firebase is initialized
        FirestoreService.enableOfflinePersistence();
      }).catchError((e) {
        debugPrint('❌ APP: Firebase init error: $e');
      }),
    ]);
    debugPrint('✅ APP: Core services initialized in parallel');
  } catch (e) {
    debugPrint('⚠️ APP: Init error: $e');
  }
}

class MyApp extends StatefulWidget {
  final Future<void>? initFuture;
  const MyApp({super.key, this.initFuture});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  /// Global navigator key used for update dialogs on resume.
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    debugPrint('📱 APP: Observer attached');

    AppInitHelper.onTransactionsSynced = () {
      debugPrint('🔄 Transactions synced - triggering refresh if needed');
      setState(() {});
    };
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    AppInitHelper.dispose();
    debugPrint('📱 APP: Observer removed');
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    debugPrint('📱 APP: Lifecycle state changed to: $state');

    if (state == AppLifecycleState.resumed) {
      debugPrint('📱 APP: App resumed - syncing transactions...');
      // Reset any stuck batch import flag on resume (e.g. after process kill or backgrounding)
      FirestoreService.resetBatchImportState();
      _syncTransactions();
      unawaited(AppInitHelper.refreshRemoteConfigOnResume());

      // Check for app updates on resume (non-blocking)
      final ctx = navigatorKey.currentContext;
      if (ctx != null) {
        UpdateService.checkOnResume(ctx);
      }
    }
  }

  Future<void> _syncTransactions() async {
    try {
      final syncedCount = await AppInitHelper.syncNow();
      debugPrint('✅ APP: Synced $syncedCount transactions');
    } catch (e) {
      debugPrint('❌ APP: Error during sync: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeService.themeModeNotifier,
      builder: (context, currentMode, child) {
        return ValueListenableBuilder<int>(
          valueListenable: CurrencyService.currencyNotifier,
          builder: (context, _, __) {
            return ValueListenableBuilder<Locale>(
              valueListenable: LocaleService.localeNotifier,
              builder: (context, locale, __) {
                return MaterialApp(
                  navigatorKey: navigatorKey,
                  title: 'Buddy',
                  debugShowCheckedModeBanner: false,
                  theme: AppTheme.lightTheme,
                  darkTheme: AppTheme.darkTheme,
                  themeMode: currentMode,
                  themeAnimationDuration: Duration.zero,
                  // ── Localization ──────────────────────────────────────────
                  locale: locale,
                  supportedLocales: supportedLocales,
                  localizationsDelegates: const [
                    AppLocalizations.delegate,
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],
                  onGenerateInitialRoutes: (initialRoute) {
                    if (initialRoute == '/widget-add') {
                      return [
                        MaterialPageRoute(
                          builder: (_) =>
                              WidgetAddModalHost(initFuture: widget.initFuture),
                          settings:
                              const RouteSettings(name: '/widget-add'),
                        ),
                      ];
                    }
                    return [
                      MaterialPageRoute(
                        builder: (_) =>
                            SplashScreen(initFuture: widget.initFuture),
                        settings: const RouteSettings(name: '/'),
                      ),
                    ];
                  },
                  onGenerateRoute: (settings) {
                    if (settings.name == '/widget-add') {
                      return MaterialPageRoute(
                        builder: (_) =>
                            WidgetAddModalHost(initFuture: widget.initFuture),
                        settings: settings,
                      );
                    }
                    return null;
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}
