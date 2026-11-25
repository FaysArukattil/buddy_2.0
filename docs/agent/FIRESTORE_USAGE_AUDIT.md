# Firestore Usage Audit — Buddy 2.0 (Phase 8 Baseline)

**Audited commit:** `0bd2e48` (`main`, version `17.6.0+29`)  
**SDK versions in workspace:** `cloud_firestore: ^5.5.1` (resolved `5.6.12`), Android `com.google.firebase:firebase-firestore:25.1.4`, `firebase_remote_config: ^5.3.0`.

---

## 1. Official Firebase Rules & SDK Behavior (Verified)

### 1.1 Spark Plan Daily Quotas & Reset
- **Daily limits (shared across all users in the project):** **50,000 document reads/day**, **20,000 document writes/day**, **20,000 document deletes/day**, **1 GiB stored data**, **10 GiB/month network egress** ([Firebase Firestore Quotas](https://firebase.google.com/docs/firestore/quotas)).
- **Reset window:** Daily quotas reset once per day at **midnight Pacific Time (PST/PDT)** ([Firebase Firestore Pricing / Quotas](https://firebase.google.com/docs/firestore/pricing)).
- Because Spark limits are **project-wide** and clients have no quota-introspection API, per-user limits in the app are advisory safeguards to prevent a single user (e.g., repeated large CSV imports or launch storms) from exhausting project quota for everyone.

### 1.2 Billing & Semantics ([Firestore Pricing](https://firebase.google.com/docs/firestore/pricing))
1. **Minimum query bill:** Every query (even `limit(1)` or a query matching `0` documents) charges **at least 1 document read**.
2. **`get()` vs `snapshots()`:**
   - `get()` charges **1 read per returned document** (minimum 1 read). Repeated `.get()` calls re-bill all returned docs every time unless `Source.cache` is used.
   - A snapshot listener (`snapshots()`) charges **1 read per document** returned on the initial listen (minimum 1) and **1 read per document added, updated, or newly excluded/included** thereafter.
   - Opening multiple listeners or tearing down and recreating listeners charges `M` reads each time it re-subscribes from server.
3. **30-minute listener reconnect rule:** With offline persistence enabled, if a listener disconnects and resumes within **30 minutes**, Firestore delivers incremental changes and only bills for changed documents. If disconnected for **longer than 30 minutes**, the resume token expires and reconnecting is billed as a **fresh query (full `M` reads)**. Closing/cancelling the listener on widget dispose (`HomeScreenState.dispose`) or leaving the app backgrounded >30m without persistence discipline triggers full re-reads on reopen.
4. **Aggregations (`count()` / `sum()`):** Charged as **1 document read per batch of up to 1,000 index entries matched** (minimum **1 read**). Confirmed available in resolved `cloud_firestore-5.6.12` (`Query.count()`, `Query.aggregate(...)`).
5. **`WriteBatch` billing:** `WriteBatch` (max 500 operations) sends one atomic RPC, **billed per document operation** (`N` sets/updates/deletes = `N` writes/deletes; zero bulk discount).

### 1.3 `RESOURCE_EXHAUSTED` Write Behavior (Verified from Installed Android SDK Bytecode)
Inspected `com.google.firebase.firestore.remote.Datastore`, `Datastore$2`, and `RemoteStore` directly inside the cached Android SDK artifact (`firebase-firestore-25.1.4-runtime.jar`):
- `Datastore.isPermanentError(FirebaseFirestoreException.Code)` maps:
  - **Transient (`false`, `iconst_0`):** `CANCELLED` (2), `UNKNOWN` (3), `DEADLINE_EXCEEDED` (4), **`RESOURCE_EXHAUSTED` (5)**, `INTERNAL` (6), `UNAVAILABLE` (7), `UNAUTHENTICATED` (8).
  - **Permanent (`true`, `iconst_1`):** `INVALID_ARGUMENT` (9), `NOT_FOUND` (10), `ALREADY_EXISTS` (11), `PERMISSION_DENIED` (12), and remaining codes 13–17.
- `Datastore.isPermanentWriteError(Status)` checks `isPermanentError(status) && status.getCode() != Status.Code.ABORTED`.
- `RemoteStore.handleWriteError(Status)`:
  - Only when `Datastore.isPermanentWriteError(status)` is `true` does it dequeue (`writePipeline.poll()`) and call `RemoteStoreCallback.handleRejectedWrite(...)` (which rejects the Dart `Future`).
  - **When `RESOURCE_EXHAUSTED` occurs (`isPermanentWriteError == false`):**
    1. The `MutationBatch` stays durable in the SDK's local SQLite persistence queue (`metadata.hasPendingWrites == true`).
    2. `WriteStream` closes and retries automatically with exponential backoff while keeping optimistic local state readable.
    3. The awaited `.set()` / `.commit()` `Future` stays pending until either quota recovers and the server ACKs, a permanent error occurs, or the client app adds a local timeout.
- **Design takeaway:**
  - Single interactive mutations and queued auto-detected syncs must **not block UI indefinitely** waiting on ACK when server is unreachable or quota-limited; local SQLite persistence keeps `hasPendingWrites == true` alive across process restarts.
  - Conversely, bulk CSV imports must **enforce client budgets before sending**, **bound chunk commit waits with timeouts**, and handle both `resource-exhausted` errors and stalled-pending timeouts cleanly without deleting pending writes or losing batch undo metadata.

---

## 2. Complete Current Inventory (`M` = Transactions, `C` = Categories, `D` = Debts, `K` = Pending Native Notifications)

### 2.1 User Profile Document (`users/{uid}`) Reads & Writes
| Location (`file:line`) | Operation | Current Cost / Frequency | Root Issue |
|---|---|---|---|
| `lib/services/preference_service.dart:102-105` | `users/{uid}.get(Source.serverAndCache)` | **1 read** per `AppInitHelper.initialize` / `reinitializeForUser` | Separate doc fetch on every app launch & auth |
| `lib/services/currency_service.dart:109-112` | `users/{uid}.get(Source.serverAndCache)` | **1 read** per `AppInitHelper.initialize` / `reinitializeForUser` | Duplicate fetch of same `users/{uid}` doc |
| `lib/services/locale_service.dart:155-158` | `users/{uid}.get(Source.serverAndCache)` | **1 read** per `AppInitHelper.initialize` / `reinitializeForUser` | 3rd duplicate fetch of same `users/{uid}` doc! |
| `lib/services/auth_service.dart:123-126` | `users/{uid}.get()` on email sign-in | **1 read** on login | Followed immediately by 3 more reads in `reinitializeForUser` |
| `lib/services/locale_service.dart:190` | `syncToFirestore` unconditionally writes when doc missing explicit flag | **1 write** per launch if out-of-sync | Coalesce / write only when changed |
| `lib/services/preference_service.dart:151-154` | `set(..., merge: true)` | **1 write** on setting toggle | OK on user action |
| `lib/services/currency_service.dart:408` | `set(..., merge: true)` | **1 write** on currency change | OK on user action |
| `lib/services/auth_service.dart:67,210,296,588,649` | `users/{uid}.set(...)` on sign-up / convert | **1 write** per onboarding/auth event | Should merge defaults cleanly |

### 2.2 Startup, Lifecycle & Duplicate Sync Triggers
| Location (`file:line`) | Operation | Current Cost / Frequency | Root Issue |
|---|---|---|---|
| `lib/services/app_init_helper.dart:51-58` | Calls `PreferenceService`, `CurrencyService`, `LocaleService` `syncFromFirestore()` in `Future.wait` | **3 reads** on `users/{uid}` per cold launch + **3 more** on account login | 3x duplication on the same document |
| `lib/services/app_init_helper.dart:109-121` | Spawns background step on **every** `initialize()` calling `seedDefaultCategories()` + `cleanupDuplicateTransactions()` | **`max(1, C)` + `max(1, M)` reads** on **every single cold launch!** + **`<= M` deletes** | Huge hidden launch cost (`M` full-collection `.get()` on every app open!) |
| `lib/services/app_init_helper.dart:177-179` | `reinitializeForUser()` calls `removeDuplicateCategories()` + `seedDefaultCategories()` | **`2 * max(1, C)` reads** | Queries `_catCol` twice unconditionally |
| `lib/main.dart:204` + `home_screen.dart:109,230` | Both `MyApp.didChangeAppLifecycleState(resumed)` and `HomeScreen.initState` + `didChangeAppLifecycleState(resumed)` call `AppInitHelper.syncNow()` | **Duplicate `syncNow()` races** on launch & resume | Double native SP scans & double query storms |

### 2.3 Transaction Collection (`users/{uid}/transactions`) Reads, Listeners, Writes, Deletes
| Location (`file:line`) | Method / Pattern | Current Cost | Root Issue |
|---|---|---|---|
| `home_screen.dart:246` via `firestore_service.dart:191-215` | `getTransactionsStream()` (`_txnCol.orderBy('date', descending: true).snapshots()`) | **`max(1, M)`** reads per listener start | Disposed on `HomeScreenState.dispose()` (`home_screen.dart:179`); detached when switching or recreating |
| `home_screen.dart:340` (`refreshData()`) | `getAllTransactions(forceRefresh: true)` | **`max(1, M)`** server reads per pull-to-refresh or mutation! | Bypasses active snapshot cache; re-downloads entire collection |
| `statistics_screen.dart:200,217` (`_load`, `refreshData`) | `getAllTransactions(forceRefresh: forceRefresh)` | **`max(1, M)`** on initial open if cache empty + **`max(1, M)`** on every pull-to-refresh! | Re-downloads full collection + static snapshot (no live stream updates without refresh) |
| `profile_screen.dart:170,174` (`_loadStats`) | Calls BOTH `getMonthlyTotals()` AND `getAllTransactions()` | **`max(1, m_month)` + `max(1, M)`** reads on open! | `getMonthlyTotals()` is redundant AND uses `.get()` instead of repo cache |
| `filtered_transactions_screen.dart:104` | `getAllTransactions()` | **`0` if cache hot, `max(1, M)` if cold/after mutation clearing** | Not live-subscribed to repository stream |
| `widget_add_modal_host.dart:80-81` | `getAllTransactions(forceRefresh: true)` after quick-add | **`max(1, M)`** server reads per quick-add! | Forces full collection server download just to update home widget |
| `add_transaction_screen.dart:189` | `getRecentTransactions(limit: 60)` (`_txnCol...get()`) | **up to 60 reads** on EVERY Add Transaction open! | Should derive top categories from in-memory repository cache (**0 reads**) |
| `csv_import/commit_service.dart:214` (`refreshCache`) | `getAllTransactions(forceRefresh: true)` after CSV import/undo | **`max(1, M)`** server reads right after importing `N` rows! | Re-downloads everything we just wrote locally |
| `setting_modal.dart:647` (CSV import open) | `getAllTransactions()` | `0` if cached, else `max(1, M)` | Should use `TransactionRepository` cache (0 extra server reads) |
| `setting_modal.dart:930, 972` (Clear Today / This Month) | `getAllTransactions()` + loop `deleteTransaction(id)` one by one | `N` individual deletes | Should batch-delete when clearing multiple docs |
| `utils/export_manager.dart:21, 66` + `csv_service.dart:187` | `getAllTransactions()` | `0` if cached, else `max(1, M)` | Must strictly read from in-memory/SQLite cache (`0` server reads) |
| `firestore_service.dart:112` (`updateTransaction`) | Calls `getAllTransactions(forceRefresh: true)` on cache miss | **`max(1, M)`** reads on widget update fallback | Only runs if cache empty; remove `forceRefresh` |
| `firestore_service.dart:357-416` (`cleanupDuplicateTransactions`) | Full `_txnCol.orderBy('date', descending: true).get()` | **`max(1, M)` reads** EVERY launch | Should run **once per user per install** over cached repo docs (**0 extra server reads**) |
| `firestore_service.dart:287-306` (`isDuplicateTransaction`) | `_txnCol.where('notificationHash', isEqualTo: hash).limit(1).get()` | **1 read per check** (even when 0 match!) | Called per queued item! |
| `firestore_service.dart:419-456` (`getMonthlyTotals`) | `_txnCol.where(date range).get()` | **`max(1, m_month)`** reads | Can compute cleanly from cached repo (`0` reads) |
| `firestore_service.dart:229-260` (`getTransactionsForMonth`) | `_txnCol.where(date range).get()` | **`max(1, m_month)`** reads | Used in `notification_service.dart:255` **on every sync** to populate `history_fs_*`! Should read cache (`0` reads) |
| `firestore_service.dart:54,96,120,141` | `addTransaction`, `updateTransaction`, `deleteTransaction`, `clearAllData` | `1` write/delete per op (loop 400/batch on clear) | OK per user action; undo still queries `where('importBatchId'...)` (`N` reads) |
| `csv_import/commit_service.dart:175,185` (`queryTransactionIdsByBatch`, `undoBatch`) | Queries `importBatchId == batchId` then deletes in chunks of 400 | **`max(1, N)` reads + `N` deletes** on undo | Storing doc IDs in batch metadata makes undo **0 reads**! |

### 2.4 Categories Collection (`users/{uid}/categories`) Reads & Writes
| Location (`file:line`) | Operation | Current Cost | Root Issue |
|---|---|---|---|
| `firestore_service.dart:521-560` (`getCategories`) | Queries `_catCol.where('type', ...).orderBy('order').get()` on **every call**! | **`max(1, C_type)` reads per call** | **Cache is never read before querying server!** Add Transaction calls it twice (`expense` + `income` = `C` reads) **every time Add opens**; `NotificationService.syncSavedTransactions` calls it twice (`C` reads) **on every sync**; `ImportCsvScreen:406-408` calls it twice! |
| `firestore_service.dart:609-668` (`seedDefaultCategories`) | Full `_catCol.get()` | **`max(1, C)` reads** on every launch | Uncached server read on every start |
| `firestore_service.dart:671-698` (`removeDuplicateCategories`) | Full `_catCol.orderBy('order').get()` | **`max(1, C)` reads** on sign-in/user-init | Should inspect cached category stream (`0` reads) |

### 2.5 Native Auto-Detected Transaction Sync Queue (`SharedPreferences`)
| Location (`file:line`) | Operation | Current Cost for `K` queued items | Root / Reliability Issues |
|---|---|---|---|
| `notification_service.dart:123-276` | `syncSavedTransactions()` | **`C` category reads + `2*K` `isDuplicateTransaction` queries + `K` single `.add()` writes + `m_month` `getTransactionsForMonth` reads** (`= C + 2K + m_month` reads + `K` writes even before deducting duplicates!) | 1. Double duplicate check (`syncSavedTransactions:153` + `addAutoDetectedTransaction:268`).<br>2. Calls `.getCategories` server query unconditionally.<br>3. Removes `prefs.remove(key)` at line 239 after `await firestore.addAutoDetectedTransaction` — if offline/timeout fails or throws, retry/loss risk; if `Commit` succeeded remotely on flaky link, non-deterministic ID could duplicate.<br>4. Runs `getTransactionsForMonth` server query **even when `K = 0`**! (`~m_month + C` reads on **every resume/home open with empty queue!**) |
| `transaction_sync_helper.dart:33-190` | Legacy/helper `txn_` sync methods | **`K` `isDuplicateTransaction` queries + `K` writes** | Same per-item server queries & single-doc writes |

### 2.6 Debts Collection (`users/{uid}/debts`) & Guest Migration
| Location (`file:line`) | Operation | Current Cost | Root Issue |
|---|---|---|---|
| `debt_service.dart:377-382` (`getDebtsStream`) | Opens new `_debtCol.orderBy('dueDate').snapshots()` per subscriber (`BorrowLendScreen:103,224`) | `max(1, D)` per listener attach / `refreshData` re-create | Should share stream if needed; `refreshData()` shouldn't re-create listener from scratch forcing re-read if connected |
| `debt_service.dart:385-419` (`getAllDebts`, `getRecentContacts`) | `.get()` server-first | `max(1, D)` | Used in Add/Edit Debt autocomplete (`getRecentContacts`) — reads all debts every time sheet opens! |
| `auth_service.dart:779-884` | `_readGuestData`, `_writeGuestDataToTarget`, `_deleteSubcollection` | Reads & copies guest docs, `WriteBatch` reused after `.commit()` if `count >= 400`! | Minor existing bug on >400 guest items if merged |

---

## 3. Worked Examples: Read / Write / Delete Cost (`Before` vs `After` Phase 8 Part A)

Assumptions & Measurement Basis:
- **Real Default Categories:** `FirestoreService.getDefaultCategories` provides **`C = 43`** non-debt categories (`33` expense + `10` income), while the compact formula illustration below originally used **`C = 14`** (`10` expense + `4` income) as an illustrative minimum custom subset before checking `getDefaultCategories`.
- **Direct Measurement (`M = 500, C = 43, D = 5, K = 5`):** Both pre-Phase-8 commit `30073cf` (run in an isolated worktree) and `HEAD` were measured directly against `CountingFirestorePlatform` (`test/services/phase8_verification_round_test.dart`):

| Scenario (`M = 500, C = 43, D = 5`) | `30073cf` Measured (`serverReads / writes / deletes`) | `HEAD` Measured (`serverReads / writes / deletes`) | Basis |
|---|---|---|---|
| **1. Cold start (init + listeners)** | `1,047 / 2 / 0` | `549 / 0 / 0` (`cacheReads: 500`) | **Measured** |
| **2. App resume (`K = 0`)** | `0 / 0 / 0` (`+500` on Home refresh) | `0 / 0 / 0` (`0` on Home refresh) | **Measured** |
| **3. Open Add Transaction** | `105 / 0 / 0` (`3` queries) | `0 / 0 / 0` | **Measured** |
| **4. Add one transaction** | `1 / 1 / 0` | `1 / 1 / 0` | **Measured** |
| **5. Auto-detect sync (`K = 5`)** | `360 / 5 / 0` (`13` queries) | `5` listener echo / `5` (`1` batch, `0` queries) | **Measured** |
| **6. Statistics (with refresh)** | `506 / 0 / 0` | `0 / 0 / 0` | **Measured** |
| **7. Filtered Transactions** | `0 / 0 / 0` (static cache) | `0 / 0 / 0` (live stream) | **Measured** |
| **8. Export CSV** | `0 / 0 / 0` | `0 / 0 / 0` | **Measured** |
| **9. Import `N = 500` rows** | `1,506 / 500 / 0` | `500` listener echo / `500 / 0` (`1` batch) | **Measured** |
| **10. Undo `500` rows** | `1,006 / 0 / 500` (`2` queries) | `0 / 0 / 500` (`0` queries) | **Measured** |
| **11. Sign-out** | `0 / 0 / 0` | `0 / 0 / 0` | **Measured** |
| **12. Sign-in (`M = 506`)** | `556 / 0 / 0` (`2` queries, `5` docGets) | `555 / 0 / 0` (`1` cache query, `4` listeners) | **Measured** |

- **Formula Extrapolation (`M = 3,000`, `M = 10,000`):** Daily totals below for larger `M` are **formula-modelled** from the verified per-operation rules (`C = 14` illustrative subset, `m_month = min(500, 0.1 * M)`):

### Scenario Formulas (1 Session After App Already Onboarded)
- **Cold launch (`Before`):**
  - `3` (`users/{uid}`) + `C` (`seedDefaultCategories`) + `M` (`cleanupDuplicateTransactions` `.get()`) + `M` (`HomeScreen` listener) + `C` (`NotificationService.getCategories` x2) + `m_month` (`NotificationService.getTransactionsForMonth`) + potential second `syncNow()` race (`C + m_month`)
  - Conservative lower bound (no race): **`3 + 2M + 2C + m_month` reads**.
- **In-session navigation + 1 manual refresh + 2 Add Txns + Profile + Stats (`Before`):**
  - Home pull-to-refresh: `+M` (`forceRefresh`)
  - Statistics initial + pull-to-refresh: `+M` (if refresh)
  - Add Transaction open (x2): `2 * (C + min(60, M))`
  - Profile open: `m_month` (`getMonthlyTotals`) + `0` (cache)
  - 2 background resumes (`syncNow` x2): `2 * (C + m_month)`
- **Phase 8 Part A (`After`):**
  - **Cold launch (listener already persisted <30m or cold session start):**
    - Shared `users/{uid}` read/listener: **`1`** read (replaces 3)
    - Shared category listener (warm local cache or 1 initial listen): **`C`** once on cold start (0 on every subsequent screen open)
    - Shared transaction listener (started once after auth): **`M`** once on fresh cold start (**0** extra from `cleanupDuplicateTransactions` — runs on cache once/uid; **0** from `HomeScreen` double-read)
    - Empty native queue (`K = 0`): **`0` reads** (instant early return before touching Firestore!)
  - **In-session Add Transaction / Stats / Profile / Export / Pull-to-refresh / 2 Resumes (`After`):**
    - Add Transaction (categories + top usage from cache): **`0` reads**
    - Statistics / Profile / Filtered / Export CSV/PDF: **`0` reads**
    - Pull-to-refresh (sync native + waitPendingWrites + re-emit): **`0` reads**
    - 2 background resumes (empty native queue): **`0` reads**

### Numeric Table (`M = 500`, `M = 3,000`, `M = 10,000`)

Assume `C = 14`, `m_month = min(500, 0.1 * M)` (`50`, `300`, `500`), `K = 5` new auto-detected notifications synced during the day, and **3 cold launches + 2 warm resumes (<30m) per day**:

| Metric / Workload | `M = 500` Before -> After | `M = 3,000` Before -> After | `M = 10,000` Before -> After |
|---|---|---|---|
| **Single cold launch (baseline Home only)** | `1,081` -> `515` (**-52%**) | `6,331` -> `3,015` (**-52%**) | `20,531` -> `10,015` (**-51%**) |
| **Daily Reads (3 launches, 2 resumes, 4 Add Txn opens, Stats refresh, Profile, Export)** | **`4,940` -> `1,545`** (**-68.7%**) | **`28,140` -> `9,045`** (**-67.9%**) | **`86,740` -> `30,045`** (**-65.4%**) |
| **Sync `K = 5` auto-detected txns (`Before`: 2×K lookups + C + m_month vs `After`: 0 reads, 1 batch)** | `74` reads / `5` writes -> **`0` reads / `1` RPC (`5` billed writes)** | `324` reads / `5` writes -> **`0` reads / `1` RPC (`5` billed writes)** | `524` reads / `5` writes -> **`0` reads / `1` RPC (`5` billed writes)** |
| **CSV Import `N = 500` rows + post-import refresh + undo** | Import `500` writes + refresh **`M` reads** (`500..10,000`) + undo **`500` reads** + **`500` deletes** | After Phase 8 A: **`0` extra refresh reads**, **`0` undo query reads** (uses saved doc IDs; query fallback only on legacy batches) | Savings on refresh + undo alone: **`1,000 .. 10,500` reads saved!** |

> [!IMPORTANT]
> Look closely at `M = 10,000` **After Part A** (`30,045` daily reads for ONE heavy user reopening the app 3 times a day!).
> Because Firebase Spark allows only **50,000 reads/day across ALL users**, **Part A** eliminates ~66–70% of completely wasted duplicate reads immediately with zero backend/query-semantics change, **and clearly proves why Part B (`updatedAt` incremental cursor sync + aggregated summaries)** will be essential in the next phase for users with thousands of transactions!

---

## 4. Audit Verdict: Proceed with Part A (`A1`–`A11`)?
**YES.** Nothing in the codebase contradicts the Phase 8 Part A architecture:
- Removing `cleanupDuplicateTransactions` per-launch `.get()`, `forceRefresh: true` in `HomeScreen`/`StatisticsScreen`/`WidgetAddModalHost`/`CommitService`, double `syncNow()` triggers, per-item `isDuplicateTransaction` queries, and uncached `getCategories` / `getRecentTransactions` / multi-`users/{uid}` fetches is strictly additive/cache-first and **100% compatible with live `17.5.1` clients** (same collection paths, same Firestore fields, plus optional additive metadata fields only).
- Verified Android SDK behavior (`Datastore.isPermanentError(RESOURCE_EXHAUSTED) == false`) confirms queued writes are preserved locally and retried automatically; we must still pair it with bounded commit timeouts, atomic disk persistence, explicit `importUsage` quota budgets, and pending-write sign-out guards so users never lose data.
