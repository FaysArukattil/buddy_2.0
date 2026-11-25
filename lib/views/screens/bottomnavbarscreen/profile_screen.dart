// ProfileScreen — clean, modern profile page.
// One teal header (avatar, name, balance), a quiet stats row, and grouped settings lists.
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:buddy/utils/colors.dart';
import 'package:buddy/utils/format_utils.dart';
import 'package:buddy/models/transaction.dart';
import 'package:buddy/services/firestore_service.dart';
import 'package:buddy/views/widgets/pending_writes_guard_dialog.dart';
import 'package:buddy/services/theme_service.dart';
import 'package:buddy/services/feedback_service.dart';
import 'package:buddy/services/support_service.dart';
import 'package:buddy/services/auth_service.dart';
import 'package:buddy/views/screens/onboarding/login_screen.dart';
import 'package:buddy/utils/app_snackbar.dart';
import 'package:buddy/views/widgets/buddy_loading_indicator.dart';
import 'package:buddy/views/widgets/buddy_refresh_control.dart';
import 'package:buddy/views/screens/filtered_transactions_screen.dart';
import 'package:buddy/views/widgets/save_guest_account_modal.dart';
import 'package:buddy/utils/app_date_format.dart';
import 'package:buddy/services/legal_service.dart';
import 'package:buddy/services/currency_service.dart';
import 'package:buddy/services/locale_service.dart';
import 'package:buddy/utils/category_l10n.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @visibleForTesting
  @visibleForTesting
  static Future<bool?> showConfirmDialogForTesting(
    BuildContext context, {
    required String title,
    required String message,
    String confirmLabel = 'Confirm',
    bool isDangerous = false,
  }) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (context) => _ModernConfirmDialog(
        title: title,
        message: message,
        confirmLabel: confirmLabel,
        isDangerous: isDangerous,
      ),
    );
  }

  static Future<bool?> showTypeToConfirmDialogForTesting(BuildContext context) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => const _ModernTypeToConfirmDialog(),
    );
  }

  @visibleForTesting
  static Future<String?> showPasswordDialogForTesting(BuildContext context) {
    return showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (context) => const _ModernPasswordDialog(),
    );
  }

  @override
  State<ProfileScreen> createState() => ProfileScreenState();
}

class ProfileScreenState extends State<ProfileScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  // Called by the parent (via GlobalKey) to refresh this tab.
  Future<void> refreshData() => _loadProfile();

  static const _mint = Color(0xFF69F0AE);
  static const _coral = Color(0xFFFF8A80);

  final AuthService _authService = AuthService();
  final ScrollController _scrollController = ScrollController();
  StreamSubscription<List<TransactionModel>>? _txnSub;
  StreamSubscription<dynamic>? _lifetimeSub;
  int? _lifetimeTotalCount;

  bool _isAccountActionLoading = false;
  String? _accountActionMessage;
  bool _isGuest = false;
  String _name = '';
  String _email = '';
  String? _photoUrl;
  DateTime? _memberSince;
  double _totalIncome = 0;
  double _totalExpense = 0;
  String _topCategory = '-';
  int _totalTxnsCount = 0;

  @override
  void initState() {
    super.initState();
    CurrencyService.currencyNotifier.addListener(_onCurrencyChanged);
    _loadProfile();
    try {
      _txnSub = FirestoreService.instance.getTransactionsStream().listen((txns) {
        if (!mounted) return;
        _applyTransactionsToStats(txns);
      });
      _lifetimeSub =
          FirestoreService.instance.getLifetimeSummaryStream().listen((summary) {
        if (!mounted || summary == null) return;
        setState(() {
          _lifetimeTotalCount = summary.totalCount;
          _totalTxnsCount = summary.totalCount;
        });
      });
    } catch (_) {}
  }

  void _onCurrencyChanged() {
    if (!mounted) return;
    setState(() {});
  }

  @override
  void dispose() {
    _txnSub?.cancel();
    _lifetimeSub?.cancel();
    CurrencyService.currencyNotifier.removeListener(_onCurrencyChanged);
    _scrollController.dispose();
    super.dispose();
  }

  // ───────────────────────── Data ─────────────────────────

  Future<void> _loadProfile() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      final prefs = await SharedPreferences.getInstance();

      final email = (user?.email ?? '').isNotEmpty
          ? user!.email!
          : (prefs.getString('email') ?? '');

      var name = prefs.getString('name') ?? user?.displayName ?? '';
      if (name.isEmpty && email.contains('@')) {
        final local = email.split('@').first;
        if (local.isNotEmpty) {
          name = local[0].toUpperCase() + local.substring(1);
        }
      }

      DateTime? memberSince = user?.metadata.creationTime;
      if (memberSince == null) {
        final saved = prefs.getString('member_since');
        if (saved != null) {
          memberSince = DateTime.tryParse(saved);
        }
      }
      if (memberSince == null) {
        memberSince = DateTime.now();
        await prefs.setString('member_since', memberSince.toIso8601String());
      } else {
        await prefs.setString('member_since', memberSince.toIso8601String());
      }

      final isGuest = await _authService.isGuestUser();
    if (!mounted) return;

      if (mounted) {
        setState(() {
          _isGuest = isGuest;
          _name = name;
          _email = email;
          _photoUrl = user?.photoURL;
          _memberSince = memberSince;
        });
      }
      _loadStats();
    } catch (e) {
      debugPrint('Error loading profile: $e');
    }
  }

  void _applyTransactionsToStats(List<TransactionModel> allTxns) {
    final now = DateTime.now();
    double income = 0.0;
    double expense = 0.0;
    final counts = <String, int>{};

    for (final t in allTxns) {
      if (t.date.year == now.year && t.date.month == now.month) {
        if (t.type == 'income') {
          income += t.amount;
        } else {
          expense += t.amount;
        }
      }
      counts[t.category] = (counts[t.category] ?? 0) + 1;
    }

    var top = '-';
    if (counts.isNotEmpty) {
      top = (counts.entries.toList()
            ..sort((a, b) => b.value.compareTo(a.value)))
          .first
          .key;
    }

    setState(() {
      _totalIncome = income;
      _totalExpense = expense;
      _topCategory = top;
      _totalTxnsCount =
          (FirestoreService.instance.isWindowedMode && _lifetimeTotalCount != null)
              ? _lifetimeTotalCount!
              : allTxns.length;
    });
  }

  Future<void> _loadStats() async {
    try {
      final allTxns = await FirestoreService.instance.getAllTransactions();
      if (!mounted) return;
      if (FirestoreService.instance.isWindowedMode) {
        try {
          final summary = await FirestoreService.instance.getLifetimeSummary();
          if (mounted) {
            _lifetimeTotalCount = summary.totalCount;
          }
        } catch (_) {}
      }
      if (!mounted) return;
      _applyTransactionsToStats(allTxns);
    } catch (e) {
      debugPrint('Error loading stats: $e');
    }
  }

  // ───────────────────────── Helpers ─────────────────────────

  String _money(double v) => FormatUtils.formatCurrency(v, compact: true);

  String _memberSinceLabel() {
    if (_memberSince == null) return context.l10n.profile_member_recent;
    return AppDateFormat.formatMonthYear(_memberSince!);
  }

  List<Color> _avatarGradient() {
    const gradients = [
      [Color(0xFF667eea), Color(0xFF764ba2)],
      [Color(0xFFf093fb), Color(0xFFf5576c)],
      [Color(0xFF4facfe), Color(0xFF00c6d7)],
      [Color(0xFF43e97b), Color(0xFF2bbfa8)],
      [Color(0xFFfa709a), Color(0xFFf0a020)],
      [Color(0xFF6a11cb), Color(0xFF2575fc)],
    ];
    if (_name.isEmpty) return gradients.first;
    return gradients[_name.codeUnitAt(0) % gradients.length];
  }

  void _goToLogin({String? message}) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => LoginScreen(infoMessage: message),
      ),
      (route) => false,
    );
  }

  // ───────────────────────── Build ─────────────────────────

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final isDark = AppColors.isDark(context);
    final topPadding = MediaQuery.of(context).padding.top;
    final headerColor = isDark
        ? const Color(0xFF0F2624)
        : const Color(0xFF0F3632);

    return Scaffold(
      backgroundColor: AppColors.backgroundOf(context),
      body: Stack(
        children: [
          // Fills the area revealed when the user over-scrolls at the top.
          Positioned( // rtl-ok: symmetric full-width
            top: 0,
            left: 0,
            right: 0,
            child: AnimatedBuilder(
              animation: _scrollController,
              builder: (context, _) {
                final offset = _scrollController.hasClients
                    ? _scrollController.offset
                    : 0.0;
                if (offset >= 0) return const SizedBox.shrink();
                return Container(
                  height: topPadding - offset + 40,
                  color: headerColor,
                );
              },
            ),
          ),
          CustomScrollView(
            controller: _scrollController,
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            slivers: [
              BuddyRefreshControl(
                onRefresh: refreshData,
                backgroundColor: headerColor,
                topPadding: topPadding,
              ),
              SliverToBoxAdapter(child: _buildHeader(isDark, topPadding)),
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  20,
                  20,
                  20,
                  MediaQuery.of(context).padding.bottom + 110,
                ),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    if (_isGuest) ...[
                      _buildGuestSaveBanner(isDark),
                      const SizedBox(height: 20),
                    ],
                    _buildStatsRow(),
                    const SizedBox(height: 28),
                    _sectionLabel(context.l10n.profile_section_appearance),
                    _buildThemeSelector(isDark),
                    const SizedBox(height: 28),
                    _sectionLabel(context.l10n.profile_section_help),
                    _group([
                      _tile(
                        icon: Icons.star_rate_rounded,
                        title: context.l10n.profile_rate_playstore,
                        subtitle: context.l10n.profile_rate_playstore_sub,
                        onTap: () => FeedbackService.openPlayStore(context),
                      ),
                      _tile(
                        icon: Icons.bug_report_outlined,
                        title: context.l10n.profile_report_bug,
                        onTap: () => FeedbackService.reportBug(context),
                      ),
                      _tile(
                        icon: Icons.lightbulb_outline_rounded,
                        title: context.l10n.profile_request_feature,
                        onTap: () => FeedbackService.requestFeature(context),
                      ),
                      _tile(
                        icon: Icons.local_cafe_outlined,
                        title: context.l10n.profile_buy_chai,
                        onTap: () => SupportService.openBuyMeChai(context),
                      ),
                      _tile(
                        icon: Icons.privacy_tip_outlined,
                        title: context.l10n.profile_privacy_policy,
                        onTap: () => LegalService.openPrivacyPolicy(context),
                      ),
                      _tile(
                        icon: Icons.description_outlined,
                        title: context.l10n.profile_terms,
                        onTap: () => LegalService.openTerms(context),
                      ),
                    ]),
                    const SizedBox(height: 28),
                    _sectionLabel(context.l10n.profile_section_account),
                    _group([
                      if (_isGuest)
                        _tile(
                          icon: Icons.cloud_done_rounded,
                          title: context.l10n.profile_signin_save,
                          subtitle: context.l10n.profile_signin_save_sub,
                          color: _mint,
                          onTap: _openSaveAccountModal,
                        ),
                      _tile(
                        icon: Icons.logout_rounded,
                        title: context.l10n.profile_logout,
                        onTap: _isAccountActionLoading ? null : _handleLogout,
                      ),
                      _tile(
                        icon: Icons.delete_outline_rounded,
                        title: context.l10n.profile_delete_account,
                        subtitle: context.l10n.profile_delete_account_sub,
                        color: const Color(0xFFD32F2F),
                        onTap: _isAccountActionLoading
                            ? null
                            : _handleDeleteAccount,
                      ),
                    ]),
                  ]),
                ),
              ),
            ],
          ),
          if (_isAccountActionLoading)
            Positioned.fill(
              child: Container(
                color: Colors.black.withValues(alpha: 0.65),
                child: Center(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 40),
                    padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 26),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF1E2631) : AppColors.cardOf(context),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.35),
                          blurRadius: 28,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const BuddyLoadingIndicator(size: 88),
                        const SizedBox(height: 16),
                        Text(
                          _accountActionMessage ?? context.l10n.profile_action_loading,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimaryOf(context),
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          context.l10n.profile_action_loading_moment,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textSecondaryOf(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildGuestSaveBanner(bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF162322) : const Color(0xFFE8F3F1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: _mint.withValues(alpha: 0.45),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E5D57).withValues(alpha: 0.12),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1E5D57), Color(0xFF2C7A72)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.cloud_upload_rounded,
                  size: 20,
                  color: _mint,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.profile_guest_banner_title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimaryOf(context),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      context.l10n.profile_guest_banner_sub,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondaryOf(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 42,
            child: ElevatedButton.icon(
              onPressed: _openSaveAccountModal,
              icon: const Icon(Icons.arrow_forward_rounded, size: 16),
              label: Text(
                context.l10n.profile_signin_save,
                style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E5D57),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ───────────────────────── Header ─────────────────────────

  Widget _buildHeader(bool isDark, double topPadding) {
    final balance = _totalIncome - _totalExpense;
    final positive = balance >= 0;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20, topPadding + 14, 20, 18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? const [Color(0xFF0F2624), Color(0xFF1E5D57)]
              : const [Color(0xFF0F3632), Color(0xFF2C7A72)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: Column(
        children: [
          // Symmetrical Frosted Profile Card: Photo on left, balanced details & status on right
          InkWell(
            onTap: _isGuest ? _openSaveAccountModal : null,
            borderRadius: BorderRadius.circular(22),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: isDark ? 0.08 : 0.12),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: _isGuest
                      ? _mint.withValues(alpha: 0.5)
                      : Colors.white.withValues(alpha: 0.18),
                  width: _isGuest ? 1.4 : 1.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 14,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _buildPhotoCard(),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GestureDetector(
                          onTap: _isGuest ? _openSaveAccountModal : _editName,
                          behavior: HitTestBehavior.opaque,
                          child: Row(
                            children: [
                              Flexible(
                                child: Text(
                                  _isGuest
                                      ? context.l10n.profile_guest_user
                                      : (_name.isEmpty ? context.l10n.profile_add_name : _name),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis, // ellipsis-ok: user data
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 19.5,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.4,
                                  ),
                                ),
                              ),
                              if (_isGuest) ...[
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: _mint.withValues(alpha: 0.22),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: _mint.withValues(alpha: 0.5),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.login_rounded,
                                        size: 11,
                                        color: _mint,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        context.l10n.profile_guest_signin_badge,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w800,
                                          color: _mint,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        if (_isGuest) ...[
                          const SizedBox(height: 4),
                          Text(
                            context.l10n.profile_guest_tap_save,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                        ] else if (_email.isNotEmpty) ...[
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              Icon(
                                Icons.alternate_email_rounded,
                                size: 12,
                                color: Colors.white.withValues(alpha: 0.72),
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  _email,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis, // ellipsis-ok: user data
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.82),
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      const SizedBox(height: 8),
                      // Member since pill
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.16),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.calendar_today_rounded,
                              size: 11,
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                            const SizedBox(width: 5),
                            Flexible(
                              child: Text(
                                context.l10n.profile_member_since(_memberSinceLabel()),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis, // ellipsis-ok: user data
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.1,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
          // Subtle horizontal divider line
          Container(
            height: 1,
            width: double.infinity,
            color: Colors.white.withValues(alpha: 0.12),
          ),
          const SizedBox(height: 14),
          Text(
            context.l10n.profile_balance_this_month,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.72),
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            FormatUtils.formatCurrency(balance, compact: false),
            maxLines: 1,
            overflow: TextOverflow.ellipsis, // ellipsis-ok: numeric amount
            style: TextStyle(
              color: positive ? Colors.white : _coral,
              fontSize: 32,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.8,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _flowChip(
                  label: context.l10n.profile_income_chip,
                  value: '+${_money(_totalIncome)}',
                  color: _mint,
                  icon: Icons.arrow_upward_rounded,
                  type: 'Income',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _flowChip(
                  label: context.l10n.profile_expenses_chip,
                  value: '-${_money(_totalExpense)}',
                  color: _coral,
                  icon: Icons.arrow_downward_rounded,
                  type: 'Expense',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }



  Widget _buildPhotoCard() {
    const cardSize = 84.0;
    final hasPhoto = _photoUrl != null && _photoUrl!.isNotEmpty;

    return GestureDetector(
      onTap: _editName,
      child: Container(
        width: cardSize,
        height: cardSize,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: hasPhoto
              ? null
              : LinearGradient(
                  colors: _avatarGradient(),
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.35),
            width: 2.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.24),
              blurRadius: 14,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: hasPhoto
              ? Image.network(
                  _photoUrl!,
                  width: cardSize,
                  height: cardSize,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _avatarFallback(cardSize),
                )
              : _avatarFallback(cardSize),
        ),
      ),
    );
  }

  Widget _avatarFallback(double size) {
    return Center(
      child: Text(
        _name.isNotEmpty ? _name.trim()[0].toUpperCase() : '?',
        style: TextStyle(
          color: Colors.white,
          fontSize: size * 0.44,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  Widget _flowChip({
    required String label,
    required String value,
    required Color color,
    required IconData icon,
    required String type,
  }) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => FilteredTransactionsScreen(type: type),
          ),
        ).then((_) => refreshData());
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.08),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withValues(alpha: 0.2),
              ),
              child: Icon(icon, size: 14, color: color),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.72),
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis, // ellipsis-ok: numeric amount
                    style: TextStyle(
                      color: color,
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────── Stats ─────────────────────────

  Widget _buildStatsRow() {
    final balance = _totalIncome - _totalExpense;
    final divider = Container(
      width: 1,
      height: 36,
      color: AppColors.borderOf(context).withValues(alpha: 0.6),
    );

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Expanded(
            child: _stat(
              context.l10n.profile_stat_top_category,
              localizedCategoryName(context, _topCategory),
              const Color(0xFFFF7043),
            ),
          ),
          divider,
          Expanded(
            child: _stat(
              context.l10n.profile_stat_saved,
              balance >= 0 ? _money(balance) : '-${_money(balance.abs())}',
              balance >= 0 ? AppColors.income : AppColors.expense,
            ),
          ),
          divider,
          Expanded(
            child: _stat(
              context.l10n.profile_stat_transactions,
              '$_totalTxnsCount',
              const Color(0xFF42A5F5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _stat(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis, // ellipsis-ok: numeric amount
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: color,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: AppColors.textSecondaryOf(context),
          ),
        ),
      ],
    );
  }

  // ───────────────────────── Settings UI ─────────────────────────

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 4, bottom: 10),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: AppColors.textSecondaryOf(context),
        ),
      ),
    );
  }

  BoxDecoration _cardDecoration() => BoxDecoration(
    color: AppColors.cardOf(context),
    borderRadius: BorderRadius.circular(20),
    border: Border.all(
      color: AppColors.borderOf(context).withValues(alpha: 0.5),
    ),
  );

  /// A single rounded card holding several tiles separated by thin dividers.
  Widget _group(List<Widget> tiles) {
    final children = <Widget>[];
    for (var i = 0; i < tiles.length; i++) {
      children.add(tiles[i]);
      if (i != tiles.length - 1) {
        children.add(
          Divider(
            height: 1,
            indent: 60,
            color: AppColors.borderOf(context).withValues(alpha: 0.5),
          ),
        );
      }
    }
    return Container(
      decoration: _cardDecoration(),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }

  Widget _tile({
    required IconData icon,
    required String title,
    String? subtitle,
    Color? color,
    required VoidCallback? onTap,
  }) {
    final tint = color ?? AppColors.textPrimaryOf(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap == null
            ? null
            : () {
                HapticFeedback.selectionClick();
                onTap();
              },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(icon, size: 22, color: color ?? AppColors.primary),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: tint,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondaryOf(context),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: AppColors.textSecondaryOf(
                  context,
                ).withValues(alpha: 0.6),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildThemeSelector(bool isDark) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeService.themeModeNotifier,
      builder: (context, mode, _) {
        final selectedIndex = mode == ThemeMode.system
            ? 0
            : (mode == ThemeMode.light ? 1 : 2);

        return Container(
          height: 48,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF141A22) : const Color(0xFFEFF2F6),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.08)
                  : Colors.black.withValues(alpha: 0.05),
            ),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final tabWidth = constraints.maxWidth / 3;

              return Stack(
                children: [
                  // Smooth animated sliding pill
                  AnimatedPositionedDirectional(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOutCubic,
                    start: selectedIndex * tabWidth,
                    top: 0,
                    bottom: 0,
                    width: tabWidth,
                    child: Container(
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF243040)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.12)
                              : Colors.black.withValues(alpha: 0.04),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(
                              alpha: isDark ? 0.35 : 0.06,
                            ),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Tab items row
                  Row(
                    children: [
                      _themeTabItem(
                        title: context.l10n.profile_theme_system,
                        icon: Icons.brightness_auto_rounded,
                        isSelected: selectedIndex == 0,
                        onTap: () {
                          HapticFeedback.lightImpact();
                          ThemeService.setThemeMode(ThemeMode.system);
                          HapticFeedback.mediumImpact();
                        },
                        isDark: isDark,
                      ),
                      _themeTabItem(
                        title: context.l10n.profile_theme_light,
                        icon: Icons.light_mode_rounded,
                        isSelected: selectedIndex == 1,
                        onTap: () {
                          HapticFeedback.lightImpact();
                          ThemeService.setThemeMode(ThemeMode.light);
                          HapticFeedback.mediumImpact();
                        },
                        isDark: isDark,
                      ),
                      _themeTabItem(
                        title: context.l10n.profile_theme_dark,
                        icon: Icons.dark_mode_rounded,
                        isSelected: selectedIndex == 2,
                        onTap: () {
                          HapticFeedback.lightImpact();
                          ThemeService.setThemeMode(ThemeMode.dark);
                          HapticFeedback.mediumImpact();
                        },
                        isDark: isDark,
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  Widget _themeTabItem({
    required String title,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    final activeColor = isDark ? Colors.white : AppColors.textPrimaryOf(context);
    final inactiveColor = isDark
        ? Colors.white.withValues(alpha: 0.45)
        : AppColors.textSecondaryOf(context);

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Center(
          child: FittedBox( // fit-ok: bounded layout scale
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 16,
                  color: isSelected ? AppColors.primary : inactiveColor,
                ),
                const SizedBox(width: 6),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected ? activeColor : inactiveColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openSaveAccountModal() {
    HapticFeedback.lightImpact();
    SaveGuestAccountModal.show(
      context,
      onSuccess: () {
        _loadProfile();
      },
    );
  }

  // ───────────────────────── Name editing ─────────────────────────

  Future<void> _editName() async {
    HapticFeedback.lightImpact();
    final newName = await showDialog<String>(
      context: context,
      barrierDismissible: true,
      builder: (context) => _ModernEditNameDialog(initialName: _name),
    );

    if (newName == null || newName.isEmpty || !mounted) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', newName);
    try {
      await FirebaseAuth.instance.currentUser?.updateDisplayName(newName);
    } catch (e) {
      debugPrint('Could not update Firebase displayName: $e');
    }
    if (!mounted) return;
    setState(() => _name = newName);
    AppSnackbar.showSuccess(context, context.l10n.profile_name_updated);
  }

  // ───────────────────────── Logout ─────────────────────────

  Future<void> _handleLogout() async {
    final isGuest = await _authService.isGuestUser();
    if (!mounted) return;

    if (isGuest) {
      final choice = await showDialog<String>(
        context: context,
        builder: (ctx) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(context.l10n.profile_logout_guest_title),
          content: Text(context.l10n.profile_logout_guest_msg),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, 'cancel'),
              child: Text(context.l10n.profile_btn_cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, 'delete'),
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFFD32F2F),
              ),
              child: Text(context.l10n.profile_logout_guest_btn_delete),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, 'save'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E5D57),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(context.l10n.profile_logout_guest_btn_save),
            ),
          ],
        ),
      );

      if (choice == 'save') {
        _openSaveAccountModal();
        return;
      }
      if (choice != 'delete' || !mounted) return;
    } else {
      final confirmed = await _showConfirmDialog(
        title: context.l10n.profile_logout_title,
        message: context.l10n.profile_logout_msg,
        confirmLabel: context.l10n.profile_logout,
      );
      if (!confirmed || !mounted) return;
    }
    if (!isGuest) {
      final safeToSignOut = await confirmProceedWithPendingWrites(
        context,
        authService: _authService,
      );
      if (!safeToSignOut || !mounted) return;
    }
    setState(() {
      _isAccountActionLoading = true;
      _accountActionMessage = isGuest ? context.l10n.profile_action_clearing_guest : context.l10n.profile_action_logging_out;
    });

    try {
      // Guests have no account to return to, so wipe their data instead.
      if (isGuest) {
        await _authService.deleteAccount();
      } else {
        await _authService.signOut();
      }
      if (!mounted) return;
      _goToLogin();
    } catch (e) {
      if (!mounted) return;
      setState(() => _isAccountActionLoading = false);
      AppSnackbar.showError(context, context.l10n.profile_snack_error(e.toString()));
    }
  }

  // ───────────────────────── Delete account ─────────────────────────

  Future<void> _handleDeleteAccount() async {
    final first = await _showConfirmDialog(
      title: context.l10n.profile_delete_title,
      message: context.l10n.profile_delete_msg,
      confirmLabel: context.l10n.profile_delete_btn_confirm,
      isDangerous: true,
    );
    if (!first || !mounted) return;

    final second = await _showTypeToConfirmDialog();
    if (!second || !mounted) return;

    setState(() {
      _isAccountActionLoading = true;
      _accountActionMessage = context.l10n.profile_action_deleting_account;
    });
    try {
      await _authService.deleteAccount();
      if (!mounted) return;
      _goToLogin(message: context.l10n.profile_delete_success);
    } catch (e) {
      if (!mounted) return;
      setState(() => _isAccountActionLoading = false);
      if (e.toString() == 'requires-recent-login') {
        await _reauthAndDelete();
      } else {
        AppSnackbar.showError(context, context.l10n.profile_snack_error(e.toString()));
      }
    }
  }

  Future<void> _reauthAndDelete() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final providers = user.providerData.map((p) => p.providerId).toList();
    var reauthed = false;

    if (providers.contains('google.com')) {
      final proceed = await _showConfirmDialog(
        title: context.l10n.profile_verify_title,
        message: context.l10n.profile_verify_msg,
        confirmLabel: context.l10n.profile_verify_btn_confirm,
        isDangerous: true,
      );
      if (!proceed) {
        if (mounted) {
          AppSnackbar.showWarning(context, context.l10n.profile_verify_cancelled);
        }
        return;
      }
      if (!mounted) return;

      setState(() {
        _isAccountActionLoading = true;
        _accountActionMessage = context.l10n.profile_action_verifying_google;
      });

      try {
        reauthed = await _authService.reauthenticate(allowInteractive: true);
      } catch (e) {
        if (!mounted) return;
        setState(() => _isAccountActionLoading = false);
        AppSnackbar.showError(context, '$e');
        return;
      }

      if (!reauthed) {
        if (!mounted) return;
        setState(() => _isAccountActionLoading = false);
        AppSnackbar.showWarning(
          context,
          context.l10n.profile_verify_google_cancelled,
        );
        return;
      }
    } else if (providers.contains('password')) {
      final password = await _showPasswordDialog();
      if (password == null) {
        if (mounted) {
          AppSnackbar.showWarning(context, context.l10n.profile_verify_cancelled);
        }
        return;
      }
      if (!mounted) return;

      setState(() {
        _isAccountActionLoading = true;
        _accountActionMessage = context.l10n.profile_action_verifying_pwd;
      });

      try {
        reauthed = await _authService.reauthenticate(
          email: user.email,
          password: password,
        );
      } catch (e) {
        if (!mounted) return;
        setState(() => _isAccountActionLoading = false);
        AppSnackbar.showError(context, '$e');
        return;
      }

      if (!reauthed) {
        if (!mounted) return;
        setState(() => _isAccountActionLoading = false);
        AppSnackbar.showError(
          context,
          context.l10n.profile_verify_pwd_incorrect,
        );
        return;
      }
    } else if (user.isAnonymous) {
      reauthed = true;
    }

    if (!reauthed || !mounted) return;

    setState(() {
      _isAccountActionLoading = true;
      _accountActionMessage = context.l10n.profile_action_deleting_account;
    });
    try {
      await _authService.deleteAccount(skipReauth: true);
      if (!mounted) return;
      _goToLogin(message: context.l10n.profile_delete_success);
    } catch (e) {
      if (!mounted) return;
      setState(() => _isAccountActionLoading = false);
      AppSnackbar.showError(context, context.l10n.profile_snack_error(e.toString()));
    }
  }

  // ───────────────────────── Dialogs ─────────────────────────

  Future<bool> _showConfirmDialog({
    required String title,
    required String message,
    String confirmLabel = 'Confirm',
    bool isDangerous = false,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: true,
      builder: (context) => _ModernConfirmDialog(
        title: title,
        message: message,
        confirmLabel: confirmLabel,
        isDangerous: isDangerous,
      ),
    );
    return result ?? false;
  }

  Future<bool> _showTypeToConfirmDialog() async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => const _ModernTypeToConfirmDialog(),
    );
    return result ?? false;
  }

  Future<String?> _showPasswordDialog() async {
    final result = await showDialog<String>(
      context: context,
      barrierDismissible: true,
      builder: (context) => const _ModernPasswordDialog(),
    );
    return result;
  }
}

// ───────────────────────── Modern Dialog Components ─────────────────────────

class _ModernConfirmDialog extends StatelessWidget {
  final String title;
  final String message;
  final String confirmLabel;
  final bool isDangerous;

  const _ModernConfirmDialog({
    required this.title,
    required this.message,
    required this.confirmLabel,
    required this.isDangerous,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    final accentColor =
        isDangerous ? const Color(0xFFEF4444) : AppColors.primary;
    final icon =
        isDangerous ? Icons.delete_forever_rounded : Icons.logout_rounded;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
        decoration: BoxDecoration(
          color: AppColors.cardOf(context),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: AppColors.borderOf(context).withValues(
              alpha: isDark ? 0.35 : 0.2,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.5 : 0.15),
              blurRadius: 28,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon Badge
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: isDark ? 0.18 : 0.12),
                shape: BoxShape.circle,
                border: Border.all(
                  color: accentColor.withValues(alpha: 0.28),
                  width: 1.5,
                ),
              ),
              child: Icon(icon, color: accentColor, size: 26),
            ),
            const SizedBox(height: 18),
            // Title
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textPrimaryOf(context),
                fontSize: 19,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 10),
            // Message
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondaryOf(context),
                fontSize: 13.5,
                height: 1.45,
              ),
            ),
            if (isDangerous) ...[
              const SizedBox(height: 16),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFEF4444).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: const Color(0xFFEF4444).withValues(alpha: 0.25),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.warning_amber_rounded,
                      size: 16,
                      color: Color(0xFFEF4444),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        context.l10n.profile_delete_cannot_undo,
                        style: TextStyle(
                          color: isDark
                              ? const Color(0xFFFF8A80)
                              : const Color(0xFFDC2626),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 22),
            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      HapticFeedback.lightImpact();
                      Navigator.pop(context, false);
                    },
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      constraints: const BoxConstraints(minHeight: 46),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 11),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.06)
                            : AppColors.surfaceOf(context),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColors.borderOf(context).withValues(
                            alpha: 0.3,
                          ),
                        ),
                      ),
                      child: FittedBox( // fit-ok: bounded layout scale
                        fit: BoxFit.scaleDown,
                        child: Text(
                          context.l10n.profile_btn_cancel,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          style: TextStyle(
                            color: AppColors.textPrimaryOf(context),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: InkWell(
                    onTap: () {
                      HapticFeedback.mediumImpact();
                      Navigator.pop(context, true);
                    },
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      constraints: const BoxConstraints(minHeight: 46),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 11),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: accentColor,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: accentColor.withValues(alpha: 0.35),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: FittedBox( // fit-ok: bounded layout scale
                        fit: BoxFit.scaleDown,
                        child: Text(
                          confirmLabel,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ModernEditNameDialog extends StatefulWidget {
  final String initialName;

  const _ModernEditNameDialog({required this.initialName});

  @override
  State<_ModernEditNameDialog> createState() => _ModernEditNameDialogState();
}

class _ModernEditNameDialogState extends State<_ModernEditNameDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialName);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      HapticFeedback.lightImpact();
      Navigator.pop(context, text);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
        decoration: BoxDecoration(
          color: AppColors.cardOf(context),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: AppColors.borderOf(context).withValues(
              alpha: isDark ? 0.35 : 0.2,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.5 : 0.15),
              blurRadius: 28,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(
                  alpha: isDark ? 0.18 : 0.12,
                ),
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.28),
                  width: 1.5,
                ),
              ),
              child: Icon(
                Icons.badge_outlined,
                color: AppColors.primary,
                size: 26,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              context.l10n.profile_edit_name_title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textPrimaryOf(context),
                fontSize: 19,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              context.l10n.profile_edit_name_sub,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondaryOf(context),
                fontSize: 13,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _controller,
              autofocus: true,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
              style: TextStyle(
                color: AppColors.textPrimaryOf(context),
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
              decoration: InputDecoration(
                hintText: context.l10n.profile_edit_name_hint,
                hintStyle: TextStyle(
                  color: AppColors.textLightOf(context),
                  fontWeight: FontWeight.normal,
                ),
                filled: true,
                fillColor: isDark
                    ? const Color(0xFF141920)
                    : AppColors.surfaceOf(context),
                prefixIcon: Icon(
                  Icons.person_outline_rounded,
                  size: 20,
                  color: AppColors.primary,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(
                    color: AppColors.borderOf(context).withValues(alpha: 0.4),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(
                    color: AppColors.borderOf(context).withValues(alpha: 0.4),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(
                    color: AppColors.primary,
                    width: 1.8,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => Navigator.pop(context),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      constraints: const BoxConstraints(minHeight: 46),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 11),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.06)
                            : AppColors.surfaceOf(context),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColors.borderOf(context).withValues(
                            alpha: 0.3,
                          ),
                        ),
                      ),
                      child: FittedBox( // fit-ok: bounded layout scale
                        fit: BoxFit.scaleDown,
                        child: Text(
                          context.l10n.profile_btn_cancel,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          style: TextStyle(
                            color: AppColors.textPrimaryOf(context),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: InkWell(
                    onTap: _submit,
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      constraints: const BoxConstraints(minHeight: 46),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 11),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.35),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: FittedBox( // fit-ok: bounded layout scale
                        fit: BoxFit.scaleDown,
                        child: Text(
                          context.l10n.profile_btn_save,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ModernTypeToConfirmDialog extends StatefulWidget {
  const _ModernTypeToConfirmDialog();

  @override
  State<_ModernTypeToConfirmDialog> createState() =>
      _ModernTypeToConfirmDialogState();
}

class _ModernTypeToConfirmDialogState extends State<_ModernTypeToConfirmDialog> {
  late final TextEditingController _controller;
  bool _isValid = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _controller.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    final valid = _controller.text.trim().toUpperCase() == 'DELETE';
    if (valid != _isValid) {
      setState(() => _isValid = valid);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    const dangerColor = Color(0xFFEF4444);

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
        decoration: BoxDecoration(
          color: AppColors.cardOf(context),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: dangerColor.withValues(alpha: 0.3),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.5 : 0.15),
              blurRadius: 28,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: dangerColor.withValues(alpha: isDark ? 0.18 : 0.12),
                shape: BoxShape.circle,
                border: Border.all(
                  color: dangerColor.withValues(alpha: 0.3),
                  width: 1.5,
                ),
              ),
              child: const Icon(
                Icons.delete_forever_rounded,
                color: dangerColor,
                size: 26,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              context.l10n.profile_final_confirm_title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textPrimaryOf(context),
                fontSize: 19,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 10),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: TextStyle(
                  color: AppColors.textSecondaryOf(context),
                  fontSize: 13.5,
                  height: 1.45,
                ),
                children: [
                  TextSpan(text: context.l10n.profile_final_confirm_prefix),
                  TextSpan(
                    text: context.l10n.profile_final_confirm_keyword,
                    style: const TextStyle(
                      color: dangerColor,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                    ),
                  ),
                  TextSpan(
                    text: context.l10n.profile_final_confirm_suffix,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _controller,
              autofocus: true,
              textAlign: TextAlign.center,
              textCapitalization: TextCapitalization.characters,
              style: TextStyle(
                color: AppColors.textPrimaryOf(context),
                fontSize: 16,
                fontWeight: FontWeight.w800,
                letterSpacing: 3,
              ),
              decoration: InputDecoration(
                hintText: context.l10n.profile_final_confirm_keyword,
                hintStyle: TextStyle(
                  color: AppColors.textLightOf(context),
                  letterSpacing: 3,
                  fontWeight: FontWeight.w600,
                ),
                filled: true,
                fillColor: isDark
                    ? const Color(0xFF141920)
                    : AppColors.surfaceOf(context),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(
                    color: AppColors.borderOf(context).withValues(alpha: 0.4),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(
                    color: AppColors.borderOf(context).withValues(alpha: 0.4),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: dangerColor,
                    width: 1.8,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => Navigator.pop(context, false),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      constraints: const BoxConstraints(minHeight: 46),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 11),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.06)
                            : AppColors.surfaceOf(context),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColors.borderOf(context).withValues(
                            alpha: 0.3,
                          ),
                        ),
                      ),
                      child: FittedBox( // fit-ok: bounded layout scale
                        fit: BoxFit.scaleDown,
                        child: Text(
                          context.l10n.profile_btn_cancel,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          style: TextStyle(
                            color: AppColors.textPrimaryOf(context),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: InkWell(
                    onTap: _isValid
                        ? () {
                            HapticFeedback.heavyImpact();
                            Navigator.pop(context, true);
                          }
                        : null,
                    borderRadius: BorderRadius.circular(14),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      constraints: const BoxConstraints(minHeight: 46),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 11),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: _isValid
                            ? dangerColor
                            : dangerColor.withValues(alpha: 0.38),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: _isValid
                            ? [
                                BoxShadow(
                                  color: dangerColor.withValues(alpha: 0.4),
                                  blurRadius: 10,
                                  offset: const Offset(0, 3),
                                ),
                              ]
                            : null,
                      ),
                      child: FittedBox( // fit-ok: bounded layout scale
                        fit: BoxFit.scaleDown,
                        child: Text(
                          context.l10n.profile_final_confirm_btn,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          style: TextStyle(
                            color: _isValid
                                ? Colors.white
                                : Colors.white.withValues(alpha: 0.6),
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ModernPasswordDialog extends StatefulWidget {
  const _ModernPasswordDialog();

  @override
  State<_ModernPasswordDialog> createState() => _ModernPasswordDialogState();
}

class _ModernPasswordDialogState extends State<_ModernPasswordDialog> {
  late final TextEditingController _controller;
  bool _obscure = true;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final pwd = _controller.text;
    if (pwd.isNotEmpty) {
      HapticFeedback.mediumImpact();
      Navigator.pop(context, pwd);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    const dangerColor = Color(0xFFEF4444);

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
        decoration: BoxDecoration(
          color: AppColors.cardOf(context),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: dangerColor.withValues(alpha: 0.3),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.5 : 0.15),
              blurRadius: 28,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: dangerColor.withValues(alpha: isDark ? 0.18 : 0.12),
                shape: BoxShape.circle,
                border: Border.all(
                  color: dangerColor.withValues(alpha: 0.3),
                  width: 1.5,
                ),
              ),
              child: const Icon(
                Icons.lock_outline_rounded,
                color: dangerColor,
                size: 26,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              context.l10n.profile_pwd_confirm_title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textPrimaryOf(context),
                fontSize: 19,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              context.l10n.profile_pwd_confirm_msg,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondaryOf(context),
                fontSize: 13,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _controller,
              obscureText: _obscure,
              autofocus: true,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
              style: TextStyle(
                color: AppColors.textPrimaryOf(context),
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
              decoration: InputDecoration(
                hintText: context.l10n.profile_pwd_confirm_hint,
                hintStyle: TextStyle(
                  color: AppColors.textLightOf(context),
                  fontWeight: FontWeight.normal,
                ),
                filled: true,
                fillColor: isDark
                    ? const Color(0xFF141920)
                    : AppColors.surfaceOf(context),
                prefixIcon: const Icon(
                  Icons.key_rounded,
                  size: 20,
                  color: dangerColor,
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscure
                        ? Icons.visibility_off_rounded
                        : Icons.visibility_rounded,
                    color: AppColors.textSecondaryOf(context),
                    size: 20,
                  ),
                  onPressed: () => setState(() => _obscure = !_obscure),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(
                    color: AppColors.borderOf(context).withValues(alpha: 0.4),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(
                    color: AppColors.borderOf(context).withValues(alpha: 0.4),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: dangerColor,
                    width: 1.8,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => Navigator.pop(context),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      height: 46,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.06)
                            : AppColors.surfaceOf(context),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppColors.borderOf(context).withValues(
                            alpha: 0.3,
                          ),
                        ),
                      ),
                      child: Text(
                        context.l10n.profile_btn_cancel,
                        style: TextStyle(
                          color: AppColors.textPrimaryOf(context),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: InkWell(
                    onTap: _submit,
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      height: 46,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: dangerColor,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: dangerColor.withValues(alpha: 0.35),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Text(
                        context.l10n.profile_pwd_confirm_btn,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
