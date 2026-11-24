package com.faysarukattil.buddy

import android.app.Activity
import android.content.Context
import android.content.Intent
import android.os.Bundle
import android.util.Log
import android.view.WindowManager
import android.app.AlertDialog
import android.graphics.Color
import android.graphics.drawable.ColorDrawable

/**
 * Popup activity for duplicate transaction confirmation.
 *
 * NOTE: This activity is no longer registered in the manifest.
 * Duplicate confirmation is now handled via notification action buttons.
 * This file is kept for reference but is effectively dead code.
 */
class DuplicateConfirmationActivity : Activity() {

    companion object {
        private const val TAG = "DuplicatePopup"
        const val EXTRA_HASH = "transaction_hash"
        const val EXTRA_AMOUNT = "amount"
        const val EXTRA_TYPE = "type"
        const val EXTRA_CATEGORY = "category"
        const val EXTRA_SIMILAR_COUNT = "similar_count"
        const val EXTRA_NOTE = "note"
    }

    private var transactionHash: String? = null

    override fun attachBaseContext(newBase: Context) {
        super.attachBaseContext(LocaleHelper.getLocalizedContext(newBase))
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        Log.d(TAG, "🎯 DuplicateConfirmationActivity started")

        if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.O_MR1) {
            setShowWhenLocked(true)
            setTurnScreenOn(true)
        } else {
            @Suppress("DEPRECATION")
            window.addFlags(
                WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED or
                WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON
            )
        }

        transactionHash = intent.getStringExtra(EXTRA_HASH)
        val amount = intent.getDoubleExtra(EXTRA_AMOUNT, 0.0)
        val type = intent.getStringExtra(EXTRA_TYPE) ?: "expense"
        val category = intent.getStringExtra(EXTRA_CATEGORY) ?: "Other"
        val similarCount = intent.getIntExtra(EXTRA_SIMILAR_COUNT, 0)
        val note = intent.getStringExtra(EXTRA_NOTE) ?: ""

        if (transactionHash == null) {
            Log.e(TAG, "❌ No transaction hash provided!")
            finish()
            return
        }

        showConfirmationDialog(amount, type, category, similarCount, note)
    }

    private fun showConfirmationDialog(
        amount: Double,
        type: String,
        category: String,
        similarCount: Int,
        note: String
    ) {
        val typeIcon = if (type == "expense") "💸" else "💰"
        val typeText = LocaleHelper.getString(
            this,
            if (type == "expense") R.string.type_expense_label else R.string.type_income_label
        )

        // Read currency symbol from SharedPreferences (set by Flutter/CurrencyService)
        val prefs = getSharedPreferences(packageName + "_HomeWidgetPlugin", Context.MODE_PRIVATE)
        val currSymbol = prefs.getString("currency_symbol", "₹") ?: "₹"

        val header = LocaleHelper.getString(this, R.string.dialog_duplicate_header)
        val amountLine = LocaleHelper.getString(this, R.string.dialog_duplicate_amount, typeIcon, currSymbol, amount.toString())
        val categoryLine = LocaleHelper.getString(this, R.string.dialog_duplicate_category, category)
        val typeLine = LocaleHelper.getString(this, R.string.dialog_duplicate_type, typeText)
        val similarLine = LocaleHelper.getString(this, R.string.dialog_duplicate_similar, similarCount)
        val promptLine = LocaleHelper.getString(this, R.string.dialog_duplicate_prompt)

        val message = """
            |$header
            |
            |$amountLine
            |$categoryLine
            |$typeLine
            |
            |$similarLine
            |
            |${if (note.isNotEmpty()) "📝 $note\n\n" else ""}$promptLine
        """.trimMargin()

        val dialog = AlertDialog.Builder(this)
            .setTitle(LocaleHelper.getString(this, R.string.dialog_duplicate_title))
            .setMessage(message)
            .setCancelable(false)
            .setPositiveButton(LocaleHelper.getString(this, R.string.dialog_duplicate_yes)) { _, _ ->
                handleUserResponse(true)
            }
            .setNegativeButton(LocaleHelper.getString(this, R.string.dialog_duplicate_no)) { _, _ ->
                handleUserResponse(false)
            }
            .create()

        dialog.show()
    }

    private fun handleUserResponse(shouldAdd: Boolean) {
        val hash = transactionHash ?: return

        if (shouldAdd) {
            // Move pending to confirmed in SharedPreferences
            val prefs = getSharedPreferences("buddy_prefs", Context.MODE_PRIVATE)
            val pendingJson = prefs.getString("pending_$hash", null)
            if (pendingJson != null) {
                prefs.edit()
                    .putString("txn_$hash", pendingJson)
                    .remove("pending_$hash")
                    .apply()
                Log.d(TAG, "✅ Transaction confirmed: $hash")
            }
        } else {
            // Remove pending
            val prefs = getSharedPreferences("buddy_prefs", Context.MODE_PRIVATE)
            prefs.edit().remove("pending_$hash").apply()
            Log.d(TAG, "❌ Transaction rejected: $hash")
        }

        finish()
    }

    @Deprecated("Deprecated in Java")
    override fun onBackPressed() {
        Log.d(TAG, "⚠️ Back button pressed — ignoring")
    }
}