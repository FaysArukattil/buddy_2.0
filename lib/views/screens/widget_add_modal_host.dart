// lib/views/screens/widget_add_modal_host.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:buddy/views/screens/add_transaction_screen.dart';
import 'package:buddy/services/csv_import/commit_service.dart';
import 'package:buddy/services/debt_service.dart';
import 'package:buddy/services/draft_service.dart';
import 'package:buddy/services/firestore_service.dart';
import 'package:buddy/services/transaction_repository.dart';
import 'package:buddy/services/user_profile_repository.dart';
import 'package:buddy/services/widget_service.dart';
import 'package:buddy/views/widgets/buddy_loading_indicator.dart';

class WidgetAddModalHost extends StatefulWidget {
  final Future<void>? initFuture;
  const WidgetAddModalHost({super.key, this.initFuture});

  static String? _lastWidgetUid;

  /// Ensures a pre-warmed quick-add Android FlutterEngine isolates/resets
  /// cached state whenever auth signs out or switches UIDs.
  @visibleForTesting
  static Future<void> syncSessionForUid(String? currentUid) async {
    final normalized = (currentUid == null || currentUid.isEmpty) ? null : currentUid;
    if (normalized == null) {
      if (_lastWidgetUid != null ||
          TransactionRepository.instance.cachedTransactions.isNotEmpty) {
        await TransactionRepository.instance.reset();
        await UserProfileRepository.instance.reset();
        await DebtService.instance.reset();
        await DraftService.resetSession();
        await CommitService.resetSession();
      }
      _lastWidgetUid = null;
      return;
    }

    if (_lastWidgetUid != null && _lastWidgetUid != normalized) {
      await TransactionRepository.instance.reset();
      await UserProfileRepository.instance.reset();
      await DebtService.instance.reset();
      await DraftService.resetSession();
      await CommitService.resetSession();
    }
    _lastWidgetUid = normalized;
    TransactionRepository.instance.ensureListenersStarted(normalized);
  }

  @override
  State<WidgetAddModalHost> createState() => _WidgetAddModalHostState();
}

class _WidgetAddModalHostState extends State<WidgetAddModalHost> {
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _initAndOpen();
  }

  Future<void> _initAndOpen() async {
    // 1. Await core Firebase/Preferences initialization
    if (widget.initFuture != null) {
      try {
        await widget.initFuture;
      } catch (e) {
        debugPrint('⚠️ WIDGET_MODAL: initFuture error: $e');
      }
    }

    // Enforce strict account isolation on pre-warmed quick-add widget engine
    try {
      final repo = TransactionRepository.instance;
      final uid = repo.hasUidOverride
          ? repo.resolveUid(null)
          : FirebaseAuth.instance.currentUser?.uid;
      await WidgetAddModalHost.syncSessionForUid(uid);
    } catch (_) {}

    if (!mounted) return;
    setState(() => _isInitialized = true);

    // 2. Open standard modal bottom sheet immediately — no auth check needed.
    //    The widget is only accessible when the app has already been opened,
    //    so the user is inherently "set up". Guest/offline use is still valid
    //    because we persist transactions locally.
    WidgetsBinding.instance.addPostFrameCallback((_) => _showAddSheet());
  }

  Future<void> _showAddSheet() async {
    // Enforce strict account isolation on pre-warmed quick-add widget engine
    try {
      final repo = TransactionRepository.instance;
      final uid = repo.hasUidOverride
          ? repo.resolveUid(null)
          : FirebaseAuth.instance.currentUser?.uid;
      await WidgetAddModalHost.syncSessionForUid(uid);
    } catch (_) {}

    if (!mounted) return;

    // Exact same modal presentation as HomeScreen
    final result = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final screenHeight = MediaQuery.sizeOf(ctx).height;
        final heightFactor = screenHeight < 680 ? 0.95 : 0.92;
        return FractionallySizedBox(
          heightFactor: heightFactor,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(28),
                ),
                child: Material(
                  color: Theme.of(ctx).scaffoldBackgroundColor,
                  child: const AddTransactionScreen(),
                ),
              ),
            ),
          ),
        );
      },
    );

    // If transaction was added, update home widget from shared repository cache (0 server reads)
    if (result == true) {
      try {
        final txns = await FirestoreService.instance.getAllTransactions();
        await WidgetService.updateFromTransactions(txns);
      } catch (e) {
        debugPrint('⚠️ Error refreshing widget after add: $e');
      }
    }

    // Finished — exit transparent activity back to Android home screen
    await SystemNavigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: _isInitialized
          ? const SizedBox.shrink()
          // Show the animated coin Lottie while initialising (matches in-app style)
          : Center(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const BuddyLoadingIndicator(size: 64),
              ),
            ),
    );
  }
}
