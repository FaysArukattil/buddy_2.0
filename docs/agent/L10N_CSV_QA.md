# Buddy — Manual QA Checklist for Localization & CSV Import (v17.6.0)

**Version:** 17.6.0+25  
**Scope:** In-App Localization (English & Arabic), RTL UI, Native Android Widgets/Notifications, CSV Import Flow, PDF Statement/Receipt Export.

---

## Part 1: Language Selection & Onboarding (Step 0)

### 1.1 Fresh Install vs. Upgrading User
- [ ] **Fresh Install**:
  - Install app with clear data / fresh install.
  - Verify **Step 0: Choose Language** appears first before Country Selection.
  - Verify exactly two active options are shown: **English** and **العربية (Arabic)**.
  - Verify Hindi and Malayalam are hidden for this release.
  - Select Arabic: verify instant RTL preview and headline updates to "اختر اللغة".
  - Tap "Continue" / "متابعة": advances to Step 1 (Country Selection).
- [ ] **Existing User (v17.5.1 Upgrade)**:
  - Launch app with `has_seen_onboarding = true`.
  - Verify Step 0 is completely bypassed and user lands directly on Login / Home.
  - App language defaults to English.

### 1.2 In-App Settings Language Switcher
- [ ] Open **Settings Modal** from Home / Profile.
- [ ] Tap **Language / اللغة** row.
- [ ] Verify bottom sheet presents **English** and **العربية**.
- [ ] Switch to **العربية**:
  - Entire app dynamically shifts to RTL layout without restart.
  - Navigation bars, titles, chips, and modals reflect Arabic strings.
  - Monetary amounts remain in LTR orientation (`AED 50.00` / `₹1,500.00`).
  - Digits remain strictly Latin `0-9`.
- [ ] Switch back to **English**:
  - App dynamically returns to LTR layout with 100% exact legacy English strings.

---

## Part 2: RTL Layout & Screen Verification (Arabic)

- [ ] **Home Screen**:
  - Greeting ("صباح الخير" / "مساء الخير"), balance cards, and action buttons properly mirrored.
  - Date headers ("اليوم", "أمس", "السبت، ٢١ نوفمبر") group identical transactions in identical order as English.
  - Floating action button (FAB) or quick-add action properly aligned.
  - Category icons and pills render without overflow on 320dp small screens.
- [ ] **Add / Edit Transaction Screen**:
  - Category selector grid mirrors properly.
  - Amount input field stays LTR for currency numbers.
  - Default category labels localized (e.g., "Food & Dining" → "المطاعم والوجبات", "Groceries" → "البقالة والمؤن").
  - Brand categories remain invariant ("Swiggy", "Netflix", "Uber", etc.).
- [ ] **Statistics Screen**:
  - Pie/Donut Chart retains LTR counter-clockwise geometry and touch handling.
  - Slices center text and category breakdown table mirror naturally.
  - Period tabs ("الأسبوع", "الشهر", "السنة", "الكل") align correctly.
- [ ] **Borrow / Lend (Debt) Screen**:
  - "Pending to Receive" ("مستحق للاستلام") and "Pending to Pay" ("مستحق للدفع") cards aligned.
  - Settlement progress bars fill from right to left in RTL.
  - WhatsApp reminder button generates properly formatted message.

---

## Part 3: Native Android Text, Widgets & Notifications

### 3.1 Home Screen Widgets (AppWidget)
- [ ] Add **Buddy Widget** (4x2 or 3x3) to Android home screen.
- [ ] Verify text is rendered programmatically in the app's chosen language:
  - Tab switcher labels: "Today" / "اليوم", "Month" / "الشهر", "Donut" / "مخطط دائري", "Heatmap" / "خريطة حرارية".
  - Metrics: "SPENT TODAY" / "المصروف اليوم", "EARNED TODAY" / "الدخل اليوم", "BALANCE" / "الرصيد", "DEFICIT" / "العجز".
  - Weekday initials in heatmap: `M T W T F S S` in English, `ن ث ر خ ج س ح` in Arabic.
  - Empty states: "No transactions today" / "لا توجد معاملات اليوم".
  - Bottom add button: "Add Transaction" / "إضافة معاملة".
- [ ] Change language in Buddy from English to Arabic:
  - Verify widgets refresh immediately and show Arabic text without changing device OS locale.
- [ ] Verify 2×2 matrix holds: device in Arabic with app in English must show English on widgets!

### 3.2 Native Push Notifications & Duplicate Confirmation
- [ ] **Auto-Added Transaction Notification**:
  - Title: "✅ Transaction Added" / "✅ تمت إضافة المعاملة".
  - Body: displays formatted currency amount and category.
- [ ] **Duplicate Detection Alert**:
  - Title: "⚠️ Same amount detected today: ..." / "⚠️ تم اكتشاف نفس المبلغ اليوم: ...".
  - Action buttons: "➕ Add" / "➕ إضافة" and "✕ Ignore" / "✕ تجاهل".
- [ ] **Duplicate Confirmation Popup Dialog**:
  - Header: "⚠️ Possible Duplicate Transaction" / "⚠️ احتمال تكرار المعاملة".
  - Buttons: "✅ Yes, Add It" / "✅ نعم، أضفها" and "❌ No, Ignore" / "❌ لا، تجاهل".
  - Follows in-app language via `attachBaseContext`.

---

## Part 4: CSV Import Flow

### 4.1 File Upload & Delimiter Detection
- [ ] Open Settings → **Import Transactions (CSV)**.
- [ ] Select standard CSV, semicolon-delimited CSV, and tab-delimited TSV.
- [ ] Verify file encoding (UTF-8, UTF-8 with BOM, Latin-1) is automatically detected without corrupted characters.

### 4.2 Column Auto-Mapping & Manual Override
- [ ] Verify standard columns (Date, Amount, Category, Type, Note) are automatically recognized.
- [ ] Verify non-standard headers can be mapped via the column mapping sheet.

### 4.3 Category Mapping & Transfer Filtering
- [ ] Verify standard aliases map to real default categories (e.g. `salary` → `Salary`, `groceries` → `Groceries`).
- [ ] Verify non-English aliases (Arabic, Hindi, Malayalam) map to valid default categories.
- [ ] Verify **Transfer rows**:
  - Matched strictly against Category column (or Type column), NEVER note/description.
  - Transfer rows skipped by default with count shown: `"{count} transfer(s) skipped"`.
  - Tapping "Include transfers" imports them as category "Transfer".

### 4.4 Duplicate Detection & Batch Import
- [ ] Import CSV containing transactions matching existing database entries (same date, amount, type).
- [ ] Verify duplicates are flagged and deselected by default.
- [ ] Tap **Import {count} transactions**:
  - Progress bar reflects batch writes.
  - Success message confirms total imported count.
  - Undo snackbar appears: tapping "Undo" deletes all imported rows cleanly.

---

## Part 5: PDF Statement & Receipt Export

### 5.1 Single Transaction Receipt
- [ ] Open Transaction Detail screen → tap **Export PDF Receipt**.
- [ ] Verify clean, executive layout:
  - English structural headers ("TRANSACTION RECEIPT", "AMOUNT", "CATEGORY", "DATE").
  - Formatted Latin currency and digits (`₹1,250.00` / `AED 250.00`).
  - User notes in Arabic render connected, shaped cursive script without tofu boxes.
  - User notes in Hindi (Devanagari) or Malayalam render with correct conjuncts and matras via Flutter text engine rasterization.

### 5.2 Monthly / Multi-Transaction Statement
- [ ] Open Statistics screen → tap **Export Statement (PDF)**.
- [ ] Verify multi-page pagination:
  - Header summary: Total Income, Total Expense, Net Balance, Savings Rate.
  - Itemized table: Date, Description/Category, Type, Amount.
  - Multi-page document flows across pages with "Page X of Y" footer.
  - Generated in under 1 second.
