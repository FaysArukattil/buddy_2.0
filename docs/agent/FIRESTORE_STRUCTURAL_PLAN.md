# Firestore Structural Scaling Plan — Phase 8 Part B (Design Only)

> [!NOTE]
> **Status:** Architectural Design Only — **NOT implemented in this phase.**  
> **Trigger condition:** Execute Part B only after analyzing Part A production telemetry and retiring or migrating `17.5.1` clients where schema rules apply.

---

## 1. Why Part A Alone Is Not Enough at Large `M`

Part A eliminates redundant duplicate fetches (`cleanupDuplicateTransactions`, `forceRefresh`, `getCategories`, multi-read `users/{uid}`, duplicate `syncNow`, per-item duplicate queries), cutting typical daily reads by **~66–69%**. However, a single shared `orderBy('date', descending: true).snapshots()` listener still re-bills **`M` reads** every time a client cold-starts after **> 30 minutes** offline/backgrounded (Firestore's persistent resume-token expiry window):

| Active Dataset `M` | Part A (`3 cold starts >30m/day`) | Spark Project Daily Cap (ALL Users Shared) | Risk |
|---|---|---|---|
| `500` | `~1,545` reads/day/user | `50,000` | ~32 DAU max |
| `3,000` | `~9,045` reads/day/user | `50,000` | ~5.5 DAU max |
| `10,000` | `~30,045` reads/day/user | `50,000` | **2 users exceed Spark limit** |

Part B reduces steady-state and cold-start reads from $O(M)$ to $O(\Delta)$ or $O(m_{\text{recent}})$.

---

## 2. Structural Options Evaluated

### Option 1: Incremental Sync via `updatedAt` Cursor + Persistent Local Snapshot

**Mechanism:**
- Store all synced `transactions` in a local SQLite/JSON/Hive mirror (`id -> TransactionModel`) alongside `lastSyncCursor` (`updatedAt` watermark + `schemaEpoch`).
- On cold start/reconnect (>30m), query ONLY:
  ```dart
  _txnCol.where('updatedAt', isGreaterThan: lastSyncCursor).orderBy('updatedAt').snapshots()
  ```
- **Multi-device delete propagation:** Hard `.delete()` leaves no document for `where('updatedAt', > cursor)` to observe! Requires switching deletes to soft-deletes (`deleted: true`, `updatedAt: serverTimestamp()`) with optional delayed GC.

**Cost Profile:**
- Initial fresh install / cache clear: `M` reads (one time).
- Subsequent cold starts (>30m): **`max(1, k_changed)`** reads (`~1–10` reads instead of `M`!).
- Writes/Deletes: `1` write per mutation (soft delete costs 1 write instead of 1 delete).

**`17.5.1` Staged-Rollout Compatibility Verdict — BLOCKER for Immediate Rollout:**
- `17.5.1` writes `createdAt` ONLY (never writes `updatedAt` on edits!) and performs hard `.delete()`.
- `17.5.1` queries `_txnCol.orderBy('date', descending: true)` with no `where('deleted', isEqualTo: false)` filter — meaning soft-deleted documents written by a newer client would **re-appear as live transactions on `17.5.1`!**
- **Verdict:** Requires minimum-version gating or retiring `17.5.1` before enabling soft-deletes.

---

### Option 2: Recent Date-Window Listener + Paged Older History + `AggregateQuery` (`count()` / `sum()`)

**SDK Support Verified:** `cloud_firestore: ^5.5.1` (locked `5.6.12`) natively provides `Query.count()` and `Query.aggregate(AggregateField.sum('amount'))`.

**Mechanism:**
- Keep ONE active snapshot listener only for a rolling recent window (e.g. **last 90 days** or **last 120 days**, `where('date', isGreaterThanOrEqualTo: windowStart).orderBy('date', descending: true)`).
- Maintain older transactions (`date < windowStart`) cached locally from on-demand lazy page loads (`startAfterDocument` + `limit(100)`) only when the user scrolls past 90 days in Statistics / Filtered History / CSV Export.
- Use server **`AggregateQuery` (`count()`, `sum('amount')`)** strictly for:
  - Profile screen lifetime stats (`count()`, `sum('amount')` filtered by `type == 'income'` / `type == 'expense'`) when full history isn't loaded locally.
  - Yearly Statistics totals when viewing a full closed past year.

**Cost Profile:**
- Aggregation billing: **1 read per batch of up to 1,000 index entries matched** (minimum 1 read). Notice at `M = 10,000`, lifetime income + expense `AggregateQuery` costs ~`ceil(M/1000) <= 10` reads vs `10,000` full doc reads (**1,000x cheaper!**), and can be cached until a local mutation or month rollover.
- Cold start (>30m): Reads ONLY recent 90 days (`m_90d`, typically `50–400` rows instead of `10,000`).
- **Firestore Index Needs:**
  - Single-field `date` index already exists by default; composite index `(type ASC, date DESC)` needed if running filtered `sum('amount')` by `(type, date)` range (`firebase.json` / Firestore console).

**`17.5.1` Staged-Rollout Compatibility Verdict — 100% COMPATIBLE:**
- Zero schema changes, zero soft-deletes, zero extra fields required on writes.
- Both `17.5.1` and newer clients write identical `TransactionModel` documents.

---

### Option 3: Client/Server Maintained Monthly Summary Docs (`FieldValue.increment`)

**Mechanism:**
- Maintain `users/{uid}/summaries/{yyyy-MM}` holding `incomeTotal`, `expenseTotal`, `txnCount`, `byCategory: {cat: total}`.
- Every transaction add/edit/delete updates both the transaction doc AND the summary doc in a `WriteBatch` using `FieldValue.increment(delta)`.

**Cost Profile & Limitations:**
- Reads for Dashboard / Statistics / Profile overview drop to **1 read per displayed month** (`1–12` reads total)!
- Writes: **2x write bill per mutation** (or `+1` summary write per CSV chunk per distinct month!).
- **Consistency & `17.5.1` Compatibility Risks:**
  - Because Buddy runs on Firebase **Spark plan** (no Cloud Functions triggers available without upgrading to Blaze!), `17.5.1` clients adding/deleting transactions will **NOT update summary docs**, causing permanent drift!
  - Even among new clients, multi-device concurrent edits or offline conflicts on category rename/retype can drift without periodic full reconciliation.

---

## 3. Outbox Pattern Evaluation (`Is a Separate Durable Outbox Required?`)

### Findings from Android SDK Source Inspection (`firebase-firestore-25.1.4-runtime.jar`)
- `Datastore.isPermanentError(RESOURCE_EXHAUSTED)` returns **`false`** (`RemoteStore.handleWriteError` only rejects on permanent errors where `isPermanentWriteError == true`).
- Therefore, **Firestore's built-in SQLite persistent write queue already acts as an OS-crash-safe persistent outbox** for:
  - Normal offline writes (`NetworkHelper.isOnline == false`),
  - Transient errors (`UNAVAILABLE`, `DEADLINE_EXCEEDED`), and
  - Project quota errors (`RESOURCE_EXHAUSTED` keeps mutations durable with `hasPendingWrites == true` and retries via exponential backoff).

### Verdict: Do NOT Build a Redundant General Transaction Outbox
A general second SQLite outbox duplicating single add/edit/delete writes would introduce split-brain risk (local UI showing outbox state vs Firestore persistence queue state, double writes if crash occurs between outbox ack and Firestore write).

**Where local disk durability IS genuinely required (Already Delivered in Part A):**
1. **Large CSV Chunked Import Checkpoint (`PendingImportSnapshot` in `AtomicFileStore`):** Firestore does not automatically resume a 400-row-per-batch Dart loop across OS process kill; saving remaining un-committed rows atomically BEFORE chunk 0 + deterministic IDs (`imp_{batchId}_{idx}`) handles crash recovery cleanly.
2. **Native Notification Queue (`SharedPreferences` `txn_<hash>`):** Written natively by Android `NotificationListenerService` when Dart isn't running, retained until `TransactionRepository` confirms commit or SQLite queue persistence (`auto_<hash>`).
3. **Sign-Out / Account-Switch Flush Guard (`waitForPendingWrites`):** Prevents wiping/switching UID while SQLite mutations haven't flushed.

---

## 4. Comparative Cost Projections (3 Cold Launches >30m/day + Typical Usage)

Assume `m_90d = min(M, 300)` transactions in recent 90 days, `2` lifetime/yearly `AggregateQuery` refreshes/day when needed:

| Scenario (`Daily Reads / User`) | Before Phase 8 | After Part A | Option 1 (`updatedAt` Cursor) | Option 2 (90d Window + `AggregateQuery` + Local Cold Page Cache) | Option 3 (Summary Docs + 90d Window) |
|---|---|---|---|---|---|
| **`M = 500`** | `4,940` | `1,545` | `~60` | `~900` (if `m_90d=300`) | `~906` |
| **`M = 3,000`** | `28,140` | `9,045` | `~60` | **`~912`** (**-96.8%** vs Before) | `~918` |
| **`M = 10,000`** | `86,740` | `30,045` | `~60` | **`~930`** (**-98.9%** vs Before) | `~925` |
| **Multi-device Delete Safe w/ `17.5.1`?** | Yes | Yes | **NO** (needs soft-delete) | **YES** | **Drifts** (no Functions) |
| **Write Amplification** | 1x | 1x | 1x (soft delete = 1 write) | **1x** | 2x (+batch split complexity) |

---

## 5. Final Recommendation for Part B Rollout

1. **Adopt Option 2 (Bounded Date-Window Listener + Lazy Older Paging + Cached `AggregateQuery`) FIRST**, paired with local disk caching of already-fetched older pages:
   - Reduces `M = 10,000` cold-start/daily reads by **~97–99%** (`30,045 -> ~930` reads/day).
   - **Zero schema change, 100% safe alongside live `17.5.1` clients**, requires no Cloud Functions / Blaze billing, and carries trivial rollback risk (just widen or remove the `date >= windowStart` filter!).
   - CSV Export / Full History views fetch older chunks (`startAfterDocument`) **only on user request** and cache them to disk (`AtomicFileStore`) with an invalidation timestamp if edited.
2. **Hold Option 1 (`updatedAt` cursor + soft-deletes) as Phase 9**, only after enforcing a minimum app version above `17.5.1` (via `UpdateService`) so old clients cannot either omit `updatedAt` or choke on `deleted == true` documents!
3. **Never add Cloud Functions dependencies or duplicate single-mutation outboxes** while staying on Spark free tier.
