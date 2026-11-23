# Buddy — Remaining Hardcoded Strings Audit

**Generated:** 2026-11-23T09:20:41.521231ZZ
**Scope:** Entire `lib/` codebase (87 Dart files)

Found **137** hardcoded user-visible text occurrences across **11** files.

## Summary by Migration Target

| Target Phase / Checkpoint | File | Hardcoded Literals Count | Description / Role | Status |
|---|---|---|---|---|
| Phase 4 Checkpoint 4c | `lib/features/onboarding/onboarding_screen.dart` | 2 | Widget / helper component | Pending |
| Phase 4 Checkpoint 4c | `lib/main.dart` | 1 | Widget / helper component | Pending |
| Phase 4 Checkpoint 4c | `lib/services/feedback_service.dart` | 4 | Support, feedback, and legal user-facing dialogs | Pending |
| Phase 4 Checkpoint 4c | `lib/services/legal_service.dart` | 2 | Support, feedback, and legal user-facing dialogs | Pending |
| Phase 4 Checkpoint 4c | `lib/services/pdf_service.dart` | 20 | Monthly / transaction PDF export headers and labels | Pending |
| Phase 4 Checkpoint 4c | `lib/services/support_service.dart` | 6 | Support, feedback, and legal user-facing dialogs | Pending |
| Phase 6 (Debug Tooling) | `lib/utils/notification_test_helper.dart` | 13 | Developer-only notification simulation test harness | Pending |
| Phase 4 Checkpoint 4c | `lib/views/screens/bottomnavbarscreen/bottom_navbar_screen.dart` | 4 | Bottom navigation tab labels (Home, Stats, Borrow & Lend, Profile) | Pending |
| Phase 4 Checkpoint 4c | `lib/views/screens/import_csv_screen.dart` | 6 | CSV Import action feedback dialogs ("Keep saved", "Undo now") | Pending |
| Phase 4 Checkpoint 4c | `lib/views/widgets/auth_shell.dart` | 1 | Widget / helper component | Pending |
| Phase 4 Checkpoint 4b | `lib/views/widgets/setting_modal.dart` | 78 | Settings modal sheet (Appearance, Currency, Data, Account) | Pending |

---

## Detailed File Breakdown

### `lib/features/onboarding/onboarding_screen.dart` (2 occurrences)

| Line | Literal | Code Snippet |
|---|---|---|
| 2046 | `RK` | `child: Text(` |
| 2082 | `Rahul Kumar` | `Text(` |

### `lib/main.dart` (1 occurrences)

| Line | Literal | Code Snippet |
|---|---|---|
| 94 | `Buddy Quick Add` | `title: 'Buddy Quick Add',` |

### `lib/services/feedback_service.dart` (4 occurrences)

| Line | Literal | Code Snippet |
|---|---|---|
| 80 | `Could not open Google Play Store` | `AppSnackbar.showError(context, 'Could not open Google Play Store');` |
| 90 | `Could not open Google Play Store` | `AppSnackbar.showError(context, 'Could not open Google Play Store');` |
| 94 | `Could not open Google Play Store` | `AppSnackbar.showError(context, 'Could not open Google Play Store');` |
| 214 | `No mail app found. Dev email ($developerEmail) copied to clipboard!` | `AppSnackbar.showInfo(` |

### `lib/services/legal_service.dart` (2 occurrences)

| Line | Literal | Code Snippet |
|---|---|---|
| 39 | `Could not open $label` | `AppSnackbar.showError(context, 'Could not open $label');` |
| 43 | `Error opening $label: $e` | `AppSnackbar.showError(context, 'Error opening $label: $e');` |

### `lib/services/pdf_service.dart` (20 occurrences)

| Line | Literal | Code Snippet |
|---|---|---|
| 246 | `BUDDY` | `pw.Text(` |
| 256 | `Personal Finance & Expense Tracker` | `pw.Text(` |
| 296 | `RECEIPT #$shortId` | `pw.Text(` |
| 388 | `TRANSACTION SPECIFICATIONS` | `pw.Text(` |
| 455 | `NOTES & REMARKS` | `pw.Text(` |
| 494 | `Buddy Expense Tracker | Verified Financial Record` | `pw.Text(` |
| 501 | `Exported on $generatedOn` | `pw.Text(` |
| 630 | `Buddy Expense Tracker | Executive Statement | Confidential` | `pw.Text(` |
| 637 | `Page ${context.pageNumber} of ${context.pagesCount}` | `pw.Text(` |
| 740 | `Buddy Expense Tracker | Executive Financial Statement` | `pw.Text(` |
| 767 | `OFFICIAL REPORT` | `child: pw.Text(` |
| 908 | `TOP SPENDING CATEGORIES BREAKDOWN` | `pw.Text(` |
| 927 | `No expenses recorded for this period.` | `child: pw.Text(` |
| 1021 | `INCOME SOURCES BREAKDOWN` | `pw.Text(` |
| 1117 | `ITEMIZED TRANSACTIONS LOG (${transactions.length})` | `pw.Text(` |
| 1282 | `BUDDY EXPENSE TRACKER` | `pw.Text(` |
| 1291 | `Available on Google Play` | `pw.Text(` |
| 1303 | `Scan the QR code with your phone camera to download Buddy for free or leave a review on Google Play.` | `pw.Text(` |
| 1334 | `OFFICIAL APP | VERIFIED STORE LISTING` | `pw.Text(` |
| 1381 | `SCAN TO OPEN` | `child: pw.Text(` |

### `lib/services/support_service.dart` (6 occurrences)

| Line | Literal | Code Snippet |
|---|---|---|
| 98 | `Support link copied to clipboard: $buyMeChaiUrl` | `AppSnackbar.showInfo(` |
| 175 | `Enjoying Buddy? ☕` | `Text(` |
| 188 | `You` | `Text(` |
| 222 | `Buy Me a Chai ☕` | `Text(` |
| 262 | `Rate App / Send Feedback` | `Text(` |
| 279 | `Maybe later` | `child: Text(` |

### `lib/utils/notification_test_helper.dart` (13 occurrences)

| Line | Literal | Code Snippet |
|---|---|---|
| 28 | `Test Notifications` | `Text(` |
| 39 | `Simulate notifications to test auto-detection` | `Text(` |
| 51 | `Debit ₹500` | `label: 'Debit ₹500',` |
| 56 | `Credit ₹2000` | `label: 'Credit ₹2000',` |
| 61 | `SBI Debit ₹100` | `label: 'SBI Debit ₹100',` |
| 66 | `SBI Credit ₹10` | `label: 'SBI Credit ₹10',` |
| 71 | `Food ₹450` | `label: 'Food ₹450',` |
| 76 | `Shopping ₹1250` | `label: 'Shopping ₹1250',` |
| 81 | `Transport ₹300` | `label: 'Transport ₹300',` |
| 86 | `Netflix Mandate ₹199` | `label: 'Netflix Mandate ₹199',` |
| 91 | `SBI UPI ₹6500` | `label: 'SBI UPI ₹6500',` |
| 96 | `ATM Card ₹3000` | `label: 'ATM Card ₹3000',` |
| 101 | `Canara Credit ₹300` | `label: 'Canara Credit ₹300',` |

### `lib/views/screens/bottomnavbarscreen/bottom_navbar_screen.dart` (4 occurrences)

| Line | Literal | Code Snippet |
|---|---|---|
| 68 | `Home` | `label: 'Home',` |
| 73 | `Stats` | `label: 'Stats',` |
| 78 | `Debts` | `label: 'Debts',` |
| 83 | `Profile` | `label: 'Profile',` |

### `lib/views/screens/import_csv_screen.dart` (6 occurrences)

| Line | Literal | Code Snippet |
|---|---|---|
| 202 | `Import error: $e` | `AppSnackbar.showError(context, 'Import error: $e');` |
| 384 | `Import failed: ${e.message}` | `Text(` |
| 410 | `Keep saved` | `child: const Text('Keep saved'),` |
| 424 | `Undo now` | `child: const Text('Undo now'),` |
| 449 | `Undo failed: $e` | `AppSnackbar.showError(context, 'Undo failed: $e');` |
| 1609 | `No categories found for this type` | `child: Text(` |

### `lib/views/widgets/auth_shell.dart` (1 occurrences)

| Line | Literal | Code Snippet |
|---|---|---|
| 334 | `BUDDY` | `const Text(` |

### `lib/views/widgets/setting_modal.dart` (78 occurrences)

| Line | Literal | Code Snippet |
|---|---|---|
| 133 | `Enable` | `AppSnackbar.showWarning(` |
| 157 | `Auto-detection enabled!` | `AppSnackbar.showSuccess(context, 'Auto-detection enabled!');` |
| 171 | `Auto-detection disabled` | `AppSnackbar.showInfo(context, 'Auto-detection disabled');` |
| 176 | `Error: $e` | `AppSnackbar.showError(context, 'Error: $e');` |
| 373 | `Export error: $e` | `AppSnackbar.showError(context, 'Export error: $e');` |
| 416 | `Import error: $e` | `AppSnackbar.showError(context, 'Import error: $e');` |
| 644 | `Undo failed: $e` | `AppSnackbar.showError(context, 'Undo failed: $e');` |
| 650 | `Clear Today\` | `title: 'Clear Today\'s Data?',` |
| 678 | `Deleted $deletedCount transaction(s) from today` | `AppSnackbar.showSuccess(` |
| 684 | `Error: $e` | `AppSnackbar.showError(context, 'Error: $e');` |
| 690 | `Clear This Month\` | `title: 'Clear This Month\'s Data?',` |
| 716 | `Deleted $deletedCount transaction(s) from this month` | `AppSnackbar.showSuccess(` |
| 722 | `Error: $e` | `AppSnackbar.showError(context, 'Error: $e');` |
| 728 | `Clear All Data?` | `title: 'Clear All Data?',` |
| 745 | `All data cleared` | `AppSnackbar.showSuccess(context, 'All data cleared');` |
| 748 | `Error: $e` | `AppSnackbar.showError(context, 'Error: $e');` |
| 756 | `Log Out?` | `title: 'Log Out?',` |
| 781 | `Error: $e` | `AppSnackbar.showError(context, 'Error: $e');` |
| 790 | `Delete Account?` | `title: 'Delete Account?',` |
| 832 | `Error: $e` | `AppSnackbar.showError(context, 'Error: $e');` |
| 845 | `Verification Required` | `title: 'Verification Required',` |
| 854 | `Account deletion cancelled.` | `AppSnackbar.showWarning(context, 'Account deletion cancelled.');` |
| 878 | `Google verification cancelled. Account was not deleted.` | `AppSnackbar.showWarning(` |
| 904 | `Error: $e` | `AppSnackbar.showError(context, 'Error: $e');` |
| 912 | `Account deletion cancelled.` | `AppSnackbar.showWarning(context, 'Account deletion cancelled.');` |
| 939 | `Incorrect password. Account not deleted.` | `AppSnackbar.showError(` |
| 966 | `Error: $e` | `AppSnackbar.showError(context, 'Error: $e');` |
| 984 | `Error: $e` | `AppSnackbar.showError(context, 'Error: $e');` |
| 1103 | `Country & currency` | `title: 'Country & currency',` |
| 1128 | `Include lending & borrowing` | `title: 'Include lending & borrowing',` |
| 1145 | `Track bank notifications` | `title: 'Track bank notifications',` |
| 1146 | `Auto-record incoming transactions` | `subtitle: 'Auto-record incoming transactions',` |
| 1162 | `Disable battery optimization` | `title: 'Disable battery optimization',` |
| 1163 | `Keeps detection reliable in background` | `subtitle:` |
| 1172 | `Enable autostart access` | `title: 'Enable autostart access',` |
| 1173 | `Required on Vivo, Xiaomi, Oppo & Samsung` | `subtitle:` |
| 1214 | `Clear today\` | `title: 'Clear today\'s data',` |
| 1215 | `Delete records logged today only` | `subtitle: 'Delete records logged today only',` |
| 1221 | `Clear this month` | `title: 'Clear this month',` |
| 1222 | `Delete records logged this month` | `subtitle: 'Delete records logged this month',` |
| 1228 | `Clear all data` | `title: 'Clear all data',` |
| 1229 | `Permanently wipe every transaction` | `subtitle: 'Permanently wipe every transaction',` |
| 1243 | `Rate on Google Play` | `title: 'Rate on Google Play',` |
| 1244 | `Share a review & rating on Play Store` | `subtitle: 'Share a review & rating on Play Store',` |
| 1252 | `Report a bug` | `title: 'Report a bug',` |
| 1253 | `Email diagnostics directly to developer` | `subtitle: 'Email diagnostics directly to developer',` |
| 1259 | `Request a feature` | `title: 'Request a feature',` |
| 1260 | `Share your ideas to improve Buddy` | `subtitle: 'Share your ideas to improve Buddy',` |
| 1267 | `Buy the developer a chai ☕` | `title: 'Buy the developer a chai ☕',` |
| 1268 | `Support Buddy\` | `subtitle: 'Support Buddy\'s development',` |
| 1276 | `Privacy policy` | `title: 'Privacy policy',` |
| 1277 | `How Buddy protects your data & notifications` | `subtitle: 'How Buddy protects your data & notifications',` |
| 1284 | `Terms of service` | `title: 'Terms of service',` |
| 1285 | `Application terms and conditions` | `subtitle: 'Application terms and conditions',` |
| 1300 | `Sign In / Save Account` | `title: 'Sign In / Save Account',` |
| 1301 | `Preserve all your guest data permanently` | `subtitle: 'Preserve all your guest data permanently',` |
| 1312 | `Sign out` | `title: 'Sign out',` |
| 1313 | `Safely sign out of your account` | `subtitle: 'Safely sign out of your account',` |
| 1321 | `Delete account` | `title: 'Delete account',` |
| 1322 | `Permanently remove account & cloud data` | `subtitle: 'Permanently remove account & cloud data',` |
| 1336 | `Buddy $_appVersion` | `Text(` |
| 1348 | `Crafted for effortless personal finance` | `Text(` |
| 1407 | `Please wait a moment...` | `Text(` |
| 1483 | `Settings` | `const Text(` |
| 1494 | `Make Buddy work your way` | `Text(` |
| 1618 | `Auto-detect` | `label: 'Auto-detect',` |
| 1633 | `Theme` | `label: 'Theme',` |
| 1994 | `System` | `title: 'System',` |
| 2002 | `Light` | `title: 'Light',` |
| 2009 | `Dark` | `title: 'Dark',` |
| 2294 | `Cancel` | `label: 'Cancel',` |
| 2345 | `Final Confirmation` | `title: 'Final Confirmation',` |
| 2395 | `Cancel` | `label: 'Cancel',` |
| 2402 | `Delete Forever` | `label: 'Delete Forever',` |
| 2437 | `Re-enter Password` | `title: 'Re-enter Password',` |
| 2439 | `For security, please re-enter your password to confirm account deletion.` | `Text(` |
| 2480 | `Cancel` | `label: 'Cancel',` |
| 2487 | `Confirm` | `label: 'Confirm',` |

