# Buddy — Remaining Hardcoded Strings Audit

**Generated:** 2026-11-23T10:25:37.725791ZZ
**Scope:** Entire `lib/` codebase (87 Dart files)

Found **41** hardcoded user-visible text occurrences across **6** files.

## Summary by Migration Target

| Target Phase / Checkpoint | File | Hardcoded Literals Count | Description / Role | Status |
|---|---|---|---|---|
| Phase 4 Checkpoint 4c | `lib/features/onboarding/onboarding_screen.dart` | 2 | Widget / helper component | Pending |
| Phase 4 Checkpoint 4c | `lib/main.dart` | 1 | Widget / helper component | Pending |
| Phase 4 Checkpoint 4c | `lib/services/pdf_service.dart` | 20 | Monthly / transaction PDF export headers and labels | Pending |
| Phase 6 (Debug Tooling) | `lib/utils/notification_test_helper.dart` | 13 | Developer-only notification simulation test harness | Pending |
| Phase 4 Checkpoint 4c | `lib/views/screens/bottomnavbarscreen/bottom_navbar_screen.dart` | 4 | Bottom navigation tab labels (Home, Stats, Borrow & Lend, Profile) | Pending |
| Phase 4 Checkpoint 4c | `lib/views/widgets/auth_shell.dart` | 1 | Widget / helper component | Pending |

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
| 69 | `Home` | `label: 'Home',` |
| 74 | `Stats` | `label: 'Stats',` |
| 79 | `Debts` | `label: 'Debts',` |
| 84 | `Profile` | `label: 'Profile',` |

### `lib/views/widgets/auth_shell.dart` (1 occurrences)

| Line | Literal | Code Snippet |
|---|---|---|
| 334 | `BUDDY` | `const Text(` |

