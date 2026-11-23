# Buddy — Remaining Hardcoded Strings Audit

**Generated:** 2026-11-23T09:52:02.506485ZZ
**Scope:** Entire `lib/` codebase (87 Dart files)

Found **70** hardcoded user-visible text occurrences across **11** files.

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
| Phase 4 Checkpoint 4b | `lib/views/widgets/setting_modal.dart` | 11 | Settings modal sheet (Appearance, Currency, Data, Account) | Pending |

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

### `lib/views/widgets/setting_modal.dart` (11 occurrences)

| Line | Literal | Code Snippet |
|---|---|---|
| 134 | `Enable` | `AppSnackbar.showWarning(` |
| 374 | `Export error: $e` | `AppSnackbar.showError(context, 'Export error: $e');` |
| 417 | `Import error: $e` | `AppSnackbar.showError(context, 'Import error: $e');` |
| 684 | `Error: $e` | `AppSnackbar.showError(context, 'Error: $e');` |
| 721 | `Error: $e` | `AppSnackbar.showError(context, 'Error: $e');` |
| 746 | `Error: $e` | `AppSnackbar.showError(context, 'Error: $e');` |
| 781 | `Error: $e` | `AppSnackbar.showError(context, 'Error: $e');` |
| 831 | `Error: $e` | `AppSnackbar.showError(context, 'Error: $e');` |
| 903 | `Error: $e` | `AppSnackbar.showError(context, 'Error: $e');` |
| 965 | `Error: $e` | `AppSnackbar.showError(context, 'Error: $e');` |
| 983 | `Error: $e` | `AppSnackbar.showError(context, 'Error: $e');` |

