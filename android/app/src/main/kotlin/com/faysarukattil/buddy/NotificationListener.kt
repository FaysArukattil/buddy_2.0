package com.faysarukattil.buddy

import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.os.Bundle
import android.service.notification.NotificationListenerService
import android.service.notification.StatusBarNotification
import android.util.Log
import com.google.firebase.analytics.FirebaseAnalytics
import org.json.JSONObject
import java.security.MessageDigest
import java.text.SimpleDateFormat
import java.util.*

/**
 * Lightweight NotificationListenerService that processes bank SMS notifications.
 *
 * Architecture:
 * - The OS keeps this service alive via the notification listener binding.
 *   NO foreground service, NO START_STICKY, NO WakeLock needed.
 * - When a notification arrives: filter → parse → save to SharedPreferences → done.
 * - When the user opens the app, Flutter reads SharedPreferences and syncs to Firestore.
 *
 * This design ensures near-zero CPU usage when idle.
 */
class NotificationListener : NotificationListenerService() {

    companion object {
        private const val TAG = "NotificationListener"
        private const val PREFS_NAME = "FlutterSharedPreferences"
        private const val KEY_PREFIX = "flutter."

        // SMS / Messaging apps — banks always send SMS for actual transactions
        private val SMS_APPS = setOf(
            "com.google.android.apps.messaging",
            "com.android.messaging",
            "com.samsung.android.messaging",
            "com.android.mms",
            "com.samsung.android.vvm",
            "com.android.providers.telephony",
            "com.nothing.messaging",
            "com.oneplus.mms",
            "com.bbm.messaging",
            "com.vivo.mms",
            "com.coloros.mms",
            "com.miui.mms",
            "com.oppo.mms",
            "com.motorola.mms",
            "com.transsion.mobile.message",
            "com.microsoft.msm",                      // Microsoft SMS Organizer
            "com.realme.messaging",                   // Realme SMS
            "com.mi.mms",                             // Xiaomi / POCO SMS
            "com.asus.message",                       // Asus SMS
            "com.sonyericsson.conversations",         // Sony SMS
            "com.htc.sense.mms",                      // HTC SMS
            "com.lenovo.ideafriend"                   // Lenovo SMS
        )

        // UPI & Payment apps (they send transaction confirmations)
        private val PAYMENT_APPS = setOf(
            "com.phonepe.app",
            "com.google.android.apps.nbu.paisa.user",  // Google Pay
            "net.one97.paytm",                        // Paytm
            "in.org.npci.upiapp",                     // BHIM UPI
            "com.dreamplug.androidapp",               // CRED
            "com.mobikwik_new",
            "com.freecharge.android"
        )

        // Official Mobile Banking Apps
        private val BANK_APPS = setOf(
            // Federal Bank
            "com.fedmobile",                          // Federal Bank (FedMobile)
            "com.fedbook",                            // FedBook

            // State Bank of India (SBI)
            "com.sbi.lotusintouch",                   // YONO SBI
            "com.sbi.SBIFreedomPlus",                 // YONO Lite SBI
            "com.sbi.upi",                            // BHIM SBI Pay
            "com.sbicard.omni",                       // SBI Card

            // ICICI Bank
            "com.csam.icici.bank.imobile",            // iMobile Pay (ICICI)
            "com.icicibank.pockets",                  // Pockets by ICICI
            "com.icicibank.corp",                     // ICICI Corporate Mobile

            // HDFC Bank
            "com.snapwork.hdfc",                      // HDFC Bank MobileBanking
            "com.hdfc.retail",                        // HDFC MobileBanking (legacy)
            "com.enstage.wibmo.hdfc",                 // PayZapp by HDFC

            // Axis Bank
            "com.axis.mobile",                        // Axis Mobile
            "com.axis.open",                          // Axis Open

            // Kotak Mahindra Bank
            "com.msf.kbank.mobile",                   // Kotak Mobile Banking
            "com.kotak.mobile.banking",
            "com.kotak811.mobile",                    // Kotak 811

            // Bank of Baroda
            "com.bankofbaroda.mconnect",              // bob World
            "com.bob.upi",                            // BOB UPI

            // Canara Bank
            "com.canara.mobility",                    // Canara ai1 Mobile Banking (Official)
            "com.canarabank.mobility",
            "com.canara.ai1",
            "com.canarabank.ai1",
            "com.canara.upi",
            "com.canarabank.upi",
            "com.canarabank.corp",

            // Punjab National Bank (PNB)
            "com.pnb.pnbone",                         // PNB ONE
            "com.pnb.upi",                            // PNB UPI

            // Union Bank of India
            "com.infrasofttech.uboi",                 // Union Bank Vyom

            // IDFC FIRST Bank
            "com.idfcfirst.bank",                     // IDFC FIRST Bank
            "com.idfcfirstbank.optimus",

            // IndusInd Bank
            "com.indusind.mobile",                    // IndusMobile

            // Yes Bank
            "com.yesbank",                            // iris by YES BANK

            // Indian Bank
            "com.infrasofttech.indianbank",           // IndOASIS

            // Central Bank of India
            "com.centbank.mb",                        // Cent Mobile

            // Bank of India
            "com.boi.mobile",                         // BOI Mobile

            // RBL Bank
            "com.rblbank.mobank",                     // MoBank

            // South Indian Bank
            "com.sib.mirrorplus",                     // SIB Mirror+

            // Karur Vysya Bank
            "com.kvb.mobilebanking",                  // DLite

            // AU Small Finance Bank
            "com.aubank.au0101",                      // AU 0101

            // Ujjivan & Equitas Small Finance Banks
            "com.ujjivan.mobilebanking",
            "com.equitasbank.mobilebanking",

            // Modern Neo-banks & Digital Banking
            "com.onecard.app",                        // OneCard
            "money.jupiter",                          // Jupiter Money
            "money.fi",                               // Fi Money
            "co.slice.android",                       // Slice
            "org.flippay.app",                        // Slice (alternate)
            "money.super",                            // Super.money
            "com.naviapp",                            // Navi
            "com.airtel.bank",                        // Airtel Payments Bank
            "com.msf.ippb",                           // India Post Payments Bank
            "com.simpl.android",                      // Simpl
            "com.lazypay.android",                    // LazyPay
            "com.paytmbank.mobile",                   // Paytm Payments Bank
            "com.jio.jiopay",                         // Jio Payments Bank / JioPay
            "in.org.npci.credence.passbook",          // BHIM Passbook
            "com.niyo.equitas",                       // NiyoX
            "com.niyo.bharat",                        // Niyo Global
            "com.samsung.android.spay",               // Samsung Wallet
            "com.samsung.android.spaymini",           // Samsung Wallet Mini

            // Additional Public & Private Sector Banks
            "com.iob.mobilebanking",                  // Indian Overseas Bank (IOB)
            "com.uco.mobilebanking",                  // UCO Bank
            "com.idbi.mpassbook",                     // IDBI Bank
            "com.idbibank.mobilebanking",             // IDBI Bank GO Mobile+
            "com.kbl.mobilebanking",                  // Karnataka Bank
            "com.bandhanbank.mobile",                 // Bandhan Bank
            "com.csb.ePayments",                      // CSB (Catholic Syrian Bank)
            "com.tmb.mobilebanking",                  // Tamilnad Mercantile Bank
            "com.dcbbank.mobile",                     // DCB Bank
            "com.dhanlaxmi.mobilebanking",            // Dhanlaxmi Bank
            "com.dbs.in.digitalbank",                 // DBS Bank India
            "in.co.digibank.app",                     // digibank by DBS
            "com.hsbc.hsbcindia",                     // HSBC India
            "com.sc.mobile.india",                    // Standard Chartered India
            "com.citibank.india.mobile",              // Citi (legacy, now Axis)
            "com.baroda.mpassbook",                   // BOB (alternate)
            "com.sbicard.app"                         // SBI Card app
        )

        private val FINANCIAL_APPS = SMS_APPS + PAYMENT_APPS + BANK_APPS

        // Apps whose notifications should NEVER be treated as transactions
        private val BLACKLISTED_APPS = setOf(
            "com.whatsapp",
            "com.whatsapp.w4b",
            "org.telegram.messenger",
            "com.instagram.android",
            "com.facebook.orca",
            "com.twitter.android",
            "com.snapchat.android",
            "com.truecaller",
            "com.jio.myjio",
            "com.myairtelapp",
            "com.bsnl.selfcare",
            "com.vi.care",
            "com.google.android.youtube",
            "com.spotify.music",
            "com.netflix.mediaclient"
        )

        // Strict promotional and spam keywords — notifications containing ANY of these are rejected immediately.
        // This filter is MANDATORY and NEVER bypassed.
        private val PROMOTIONAL_AND_SPAM_KEYWORDS = listOf(
            // Promotional incentives & reward offers
            "get up to", "get upto", "getup to", "getupto",
            "up to rs", "up to inr", "up to ₹", "upto rs", "upto inr", "upto ₹",
            "up to ", "upto ",
            "win up to", "win upto", "stand a chance", "chance to win", "win a ", "win cash", "win rewards",
            "earn up to", "earn upto", "earn cash", "earn rewards", "start earning",
            "flat cashback", "flat rs", "flat ₹", "flat inr", "cashback offer", "cashback on", "cashback when",
            "cashback alert", "cashback waiting", "cashback voucher", "claim cashback", "cashback from",
            "scratch card", "rewards waiting", "unlock rewards", "exclusive offer", "special offer",
            "limited time", "limited period", "hurry", "valid till", "expires on", "expiring soon",
            "discount", "promo code", "coupon code", "use code", "voucher code",
            "congratulations", "congrats", "you've won", "you have won", "you are eligible", "you're eligible",
            "pre-approved", "pre approved", "instant loan", "loan approved", "apply for loan",
            "credit card offer", "apply now", "click here", "click to", "tap here", "tap to",
            "download now", "install now", "subscribe now", "join now", "avail now", "claim now",
            "invite friends", "refer friends", "referral bonus", "refer & earn", "refer and earn",
            "free recharge", "bonus cash", "spin and win", "spin & win",

            // Reminders & Due Dates (NOT a completed payment)
            "is due", "are due", "bill due", "payment due", "amount due", "due on", "due date", "pay by ", "pay before",
            "bill reminder", "recharge reminder", "upcoming bill", "upcoming payment", "overdue",
            "outstanding balance", "recharge now", "plan expiry", "plan expiring", "validity expiring",
            "renew plan", "auto-pay scheduled", "mandate scheduled",
            "will be debited", "will be auto-debited", "will be auto debited", "will be deducted",
            "scheduled to be debited", "scheduled on", "scheduled for", "mandate set for", "upcoming mandate",
            "e-mandate created", "mandate successfully registered", "pre-debit", "pre debit",
            "ensure sufficient balance", "maintain sufficient balance", "keep sufficient balance",
            "sufficient balance in", "sufficient balance to", "add funds", "avoid cancellation", "avoid failure",

            // Utility, Telecom & Biller Receipt Confirmations (Operator receipts, NOT bank transaction alerts)
            "for your jiohome", "for your jiofiber", "for your jio home", "for your jio fiber",
            "jiohome connection", "jiofiber connection", "jio fixedvoice", "jiofixedvoice", "fixedvoice",
            "for your connection", "towards your connection", "for your broadband", "for your dth",
            "has been received", "is received with thanks", "received with thanks",
            "payment received with thanks", "payment received for your", "payment received towards",
            "payment received against", "received towards your", "received against your",
            "recharge successful", "recharge is successful", "recharge of rs", "recharge with",
            "recharge done", "bill payment successful", "bill payment received",
            "bill paid successfully", "payment has been received",

            // IPO / ASBA Blocked Funds & Liens (Funds held, NOT actual spend)
            "is blocked in your", "has been blocked in", "amount has been blocked", "funds blocked",
            "blocked in your a/c", "blocked in your account", "asba", "earmarked in your",
            "earmarked for", "amount earmarked",

            // EMI Conversion Marketing (Marketing spend conversion, NOT new spend)
            "convert your", "smartemi", "into emi", "into easy emi", "convert to emi", "convert this transaction",

            // Payment Requests (someone asking for money, NOT a completed payment)
            "requested money", "has requested", "request received", "collect request", "payment request",
            "request to pay",

            // Failed / Declined transactions
            "failed", "declined", "unsuccessful", "cancelled", "rejected", "timed out", "could not be processed",

            // Loan / Credit Application & Processing (NOT actual money movement)
            "loan amount of", "for processing", "received your application",
            "loan application", "loan proposal", "loan processed",
            "application received", "application has been", "application for",
            "technical feasibility", "feasibility report", "proposal bearing",
            "loan disbursement initiated", "disbursement request",
            "loan sanction", "sanctioned amount", "sanction letter",
            "rlms app ref", "surya ghar", "pmay", "pm awas",
            "subsidy application", "subsidy request",
            "emi starts from", "emi will start",
            "loan eligibility", "eligible for loan", "loan offer",
            "credit limit increased", "limit enhanced",

            // Chat, messaging, conversations & social updates (NOT financial transactions)
            "sent you a message", "sent a message", "new message", "message from",
            "chat from", "started a chat", "in chat", "unread message", "messages from",
            "sent you a photo", "sent you a video", "sent you an image", "sent you a sticker",
            "sent you a document", "sent you an audio", "sent you a file", "sent you a link",
            "sent you a contact", "sent a photo", "sent a sticker", "sent a link",
            "replied to your", "replied to you", "shared a link", "shared a post",
            "shared a video", "shared a photo", "shared an image",
            "rate us", "review us", "how was your experience",

            // Security, Admin & OTPs (not transactions)
            "otp", "verification code", "one time password", "one-time password", "one-time-password",
            "one-time passcode", "one time passcode", "auth code", "security code", "secret code", "login code",
            "kyc", "pan card", "aadhaar", "link aadhaar", "update kyc", "block your", "freeze"
        )

        // Bank account & card patterns — matching A/c XX1549, a/c X1549, A/c ending 1234, Card ending 1234, etc.
        private val ACCOUNT_PATTERN = Regex(
            """(?:a/c|a\.c|acct?|account|card|credit\s*card|debit\s*card)\s*(?:no\.?|num(?:ber)?\.?|ending(?:\s+(?:with|in))?|linked\s+to)?\s*[:.-]*\s*[xX*.]*\d{2,}""",
            RegexOption.IGNORE_CASE
        )

        // UPI Reference / RRN / UTR / Transaction ID pattern
        private val UPI_REF_PATTERN = Regex(
            """(?:upi\s*(?:ref|reference)?(?:\s*no)?|ref(?:\s*no)?\.?|txn(?:\s*id)?\.?|transaction\s*id|rrn|utr(?:\s*no)?|imps(?:\s*ref)?|neft(?:\s*ref)?|rtgs(?:\s*ref)?|upi\/(?:dr|cr|rev|p2a|p2m|p2p)?\/?\d{6,})[\s:.-]*[A-Za-z0-9]{6,}""",
            RegexOption.IGNORE_CASE
        )

        // Bank balance pattern — matching BAL-Rs.60001.27, Bal Rs 37010.08, Avail Bal: Rs 15000, Avl Bal: Rs. 15000, etc.
        private val BALANCE_PATTERN = Regex(
            """(?:bal|balance|avbl\.?\s*bal(?:ance)?|avl\.?\s*bal(?:ance)?|avail\.?\s*bal(?:ance)?|available\s*bal(?:ance)?|total\s*bal(?:ance)?|total\s*avail\.?\s*bal(?:ance)?|clear\s*bal(?:ance)?|net\s*bal(?:ance)?|updated\s*bal(?:ance)?|new\s*bal(?:ance)?|remaining\s*bal(?:ance)?|a/c\s*bal(?:ance)?|avail\.?\s*(?:credit\s*)?lmt|avail\.?\s*(?:credit\s*)?limit|available\s*(?:credit\s*)?limit|total\s*(?:credit\s*)?limit|credit\s*limit|card\s*limit)[\s:.-]*(?:is\s*)?(?:rs\.?\s*|inr\s*|₹\s*)?[0-9,]+\.?[0-9]*""",
            RegexOption.IGNORE_CASE
        )

        // Dedicated credit limit clause pattern to mask out available credit limit clauses
        private val CREDIT_LIMIT_CLAUSE = Regex(
            """\b(?:avl|avail|available|total)?\.?\s*(?:credit\s+)?(?:limit|lmt)\b\s*(?:is)?\s*:?\s*(?:inr|rs\.?|₹|[A-Z]{3}|[$€£¥₩])?\s*[0-9,]*\.?\d+""",
            RegexOption.IGNORE_CASE
        )

        // Amount pattern — supports prefix (Rs.500), suffix (500 INR), or contextual actions (debited by 500)
        private val AMOUNT_PATTERN = Regex(
            """(?:Rs\.?|INR|₹)[\s:.-]*([0-9]+(?:,[0-9]+)*(?:\.[0-9]+)?)|([0-9]+(?:,[0-9]+)*(?:\.[0-9]+)?)[\s:.-]*(?:Rs\.?|INR|₹)|(?:debited\s+(?:by|for|with)|credited\s+(?:with|by|for)|spent|paid|amount\s+of|txn\s+of|transfer\s+of)\s*(?:Rs\.?|INR|₹)?[\s:.-]*([0-9]+(?:,[0-9]+)*(?:\.[0-9]+)?)""",
            RegexOption.IGNORE_CASE
        )

        // Explicit debit patterns in bank SMS / UPI text
        private val DEBIT_ACTION_PATTERN = Regex(
            """(?:debited\s*(?:(?:from|for|with|by|towards|on)\s*)?(?:rs\.?|inr|₹)?\s*[0-9,]+|(?:rs\.?|inr|₹)\s*[0-9,.]+\s*(?:has been\s+|is\s+|was\s+|got\s+)?(?:debited|withdrawn|spent|paid|transferred|sent|deducted|charged|utilized)|(?:debit|debiting)\s+(?:of|by|for)\s*(?:rs\.?|inr|₹)?\s*[0-9,]+|(?:spent|paid|withdrawn|transferred|sent|deducted|charged|utilized)\s*(?:rs\.?|inr|₹)?\s*[0-9,]+|(?:rs\.?|inr|₹)?\s*[0-9,.]+\s*withdrawn\s*[@]?)""",
            RegexOption.IGNORE_CASE
        )

        // Explicit credit patterns in bank SMS / UPI text
        private val CREDIT_ACTION_PATTERN = Regex(
            """(?:credited\s*(?:(?:to|with|by|in|into|for)\s*)?(?:your\s+)?(?:a/c|acct|account)?|(?:rs\.?|inr|₹)\s*[0-9,.]+\s+(?:has been\s+|is\s+|was\s+|got\s+)?credited|(?:credit|crediting)\s+(?:of|by|for)\s*(?:rs\.?|inr|₹)?\s*[0-9,]+|received\s+(?:rs\.?|inr|₹)\s*[0-9,.]+|received\s+(?:from|in|into|to)\b|(?:you\s+(?:have\s+)?)?received\s+(?:rs\.?|inr|₹)\s*[0-9,.]+|(?:\bcredited\b)|(?:refund|reversal|cashback)\s*(?:of)?\s*(?:rs\.?|inr|₹)?\s*[0-9,]+)""",
            RegexOption.IGNORE_CASE
        )

        /**
         * Checks whether phrases like "block your card" or "freeze your account" are part of an
         * official bank fraud reporting disclaimer (mandated by RBI for every transaction SMS)
         * rather than a scam or account suspension warning.
         */
        private fun isFraudReportingDisclaimer(lowerText: String): Boolean {
            return lowerText.contains("if not done by") ||
                   lowerText.contains("if not you") ||
                   lowerText.contains("if not u") ||
                   lowerText.contains("if not authorized") ||
                   lowerText.contains("if unauthorized") ||
                   lowerText.contains("not your transaction") ||
                   lowerText.contains("to block") ||
                   lowerText.contains("call ") ||
                   lowerText.contains("forward this") ||
                   lowerText.contains("fwd this") ||
                   lowerText.contains("sms block")
        }

        // ── Merchant → Category mapping (all lowercase for matching) ──
        // Category names match the app's default categories in FirestoreService:
        // 'Swiggy', 'Zomato', 'Zepto', 'Instamart', 'Amazon', 'Flipkart', 'Myntra',
        // 'Transport', 'Uber', 'Ola', 'Rapido', 'Fuel', 'Netflix', 'YouTube', 'Spotify',
        // 'Hotstar', 'Gym & Fitness', 'Medical', 'Education', 'Rent', 'Bills & Utilities',
        // 'Recharge', 'Coffee', 'Travel', 'Party', 'Gifts & Charity', 'Subscriptions',
        // 'Local Food', 'Jio Internet', 'WiFi', 'Other'
        // Income categories:
        // 'Salary', 'Freelance', 'Business', 'Investment', 'Interest', 'Refund',
        // 'Gift', 'Cashback', 'Rental Income', 'Other'
        private val MERCHANT_CATEGORY_MAP: Map<String, Pair<String, Int>> = mapOf(
            // Food delivery & quick commerce
            "zomato" to Pair("Zomato", 63286),
            "swiggy" to Pair("Swiggy", 63129),
            "zepto" to Pair("Zepto", 62922),
            "instamart" to Pair("Instamart", 983521),
            "blinkit" to Pair("Zepto", 62922),
            "bigbasket" to Pair("Instamart", 983521),
            "dunzo" to Pair("Zepto", 62922),
            "talabat" to Pair("Local Food", 63609),
            "deliveroo" to Pair("Local Food", 63609),
            "careem food" to Pair("Local Food", 63609),

            // Shopping & E-commerce
            "amazon" to Pair("Amazon", 63522),
            "flipkart" to Pair("Flipkart", 983407),
            "myntra" to Pair("Myntra", 63033),
            "ajio" to Pair("Myntra", 63033),
            "meesho" to Pair("Flipkart", 983407),
            "nykaa" to Pair("Myntra", 63033),
            "snapdeal" to Pair("Flipkart", 983407),
            "croma" to Pair("Flipkart", 983407),
            "reliance" to Pair("Amazon", 63522),
            "decathlon" to Pair("Amazon", 63522),
            "ikea" to Pair("Amazon", 63522),
            "shein" to Pair("Amazon", 63522),
            "temu" to Pair("Amazon", 63522),
            "costco" to Pair("Amazon", 63522),
            "target" to Pair("Amazon", 63522),
            "walmart" to Pair("Amazon", 63522),
            "zara" to Pair("Myntra", 63033),
            "centrepoint" to Pair("Amazon", 63522),
            "sharaf dg" to Pair("Flipkart", 983407),

            // Groceries & Supermarkets
            "carrefour" to Pair("Instamart", 983521),
            "lulu" to Pair("Instamart", 983521),
            "spinneys" to Pair("Instamart", 983521),
            "waitrose" to Pair("Instamart", 983521),
            "spar" to Pair("Instamart", 983521),
            "supermarket" to Pair("Instamart", 983521),
            "hypermarket" to Pair("Instamart", 983521),
            "dmart" to Pair("Instamart", 983521),
            "jiomart" to Pair("Instamart", 983521),
            "grocery" to Pair("Instamart", 983521),

            // Rides & Transport & Fuel
            "uber" to Pair("Uber", 63616),
            "ola" to Pair("Ola", 63616),
            "rapido" to Pair("Rapido", 983646),
            "careem" to Pair("Uber", 63616),
            "grab" to Pair("Uber", 63616),
            "bolt" to Pair("Uber", 63616),
            "yango" to Pair("Uber", 63616),
            "salik" to Pair("Transport", 63155),
            "toll" to Pair("Transport", 63155),
            "parking" to Pair("Transport", 63155),
            "namma yatri" to Pair("Uber", 63616),
            "fuel" to Pair("Fuel", 63597),
            "petrol" to Pair("Fuel", 63597),
            "diesel" to Pair("Fuel", 63597),
            "indian oil" to Pair("Fuel", 63597),
            "hp petrol" to Pair("Fuel", 63597),
            "bharat petroleum" to Pair("Fuel", 63597),
            "shell" to Pair("Fuel", 63597),
            "metro" to Pair("Transport", 63155),
            "irctc" to Pair("Travel", 63346),
            "redbus" to Pair("Travel", 63346),

            // Entertainment & Streaming
            "netflix" to Pair("Netflix", 983645),
            "youtube" to Pair("YouTube", 983086),
            "spotify" to Pair("Spotify", 63725),
            "hotstar" to Pair("Hotstar", 63584),
            "disney" to Pair("Hotstar", 63584),
            "prime video" to Pair("Netflix", 983645),
            "jio cinema" to Pair("Hotstar", 63584),
            "sonyliv" to Pair("Hotstar", 63584),
            "zee5" to Pair("Hotstar", 63584),
            "bookmyshow" to Pair("Hotstar", 63584),
            "pvr" to Pair("Hotstar", 63584),
            "inox" to Pair("Hotstar", 63584),

            // Bills, Utilities & Recharge
            "jio fiber" to Pair("Jio Internet", 983319),
            "jiofiber" to Pair("Jio Internet", 983319),
            "airtel" to Pair("Recharge", 983160),
            "jio" to Pair("Recharge", 983160),
            "vodafone" to Pair("Recharge", 983160),
            "vi " to Pair("Recharge", 983160),
            "bsnl" to Pair("Recharge", 983160),
            "recharge" to Pair("Recharge", 983160),
            "wifi" to Pair("WiFi", 983743),
            "broadband" to Pair("WiFi", 983743),
            "act fibernet" to Pair("WiFi", 983743),
            "electricity" to Pair("Bills & Utilities", 983265),
            "water bill" to Pair("Bills & Utilities", 983265),
            "gas bill" to Pair("Bills & Utilities", 983265),
            "bill" to Pair("Bills & Utilities", 983265),
            "dewa" to Pair("Bills & Utilities", 983265),
            "sewa" to Pair("Bills & Utilities", 983265),
            "stc" to Pair("Recharge", 983160),
            "etisalat" to Pair("Recharge", 983160),
            "du " to Pair("Recharge", 983160),
            "mobily" to Pair("Recharge", 983160),
            "ooredoo" to Pair("Recharge", 983160),
            "zain" to Pair("Recharge", 983160),

            // Food & Cafes
            "coffee" to Pair("Coffee", 63061),
            "starbucks" to Pair("Coffee", 63061),
            "cafe" to Pair("Coffee", 63061),
            "domino" to Pair("Local Food", 63609),
            "pizza hut" to Pair("Local Food", 63609),
            "mcdonald" to Pair("Local Food", 63609),
            "kfc" to Pair("Local Food", 63609),
            "burger king" to Pair("Local Food", 63609),
            "subway" to Pair("Local Food", 63609),
            "restaurant" to Pair("Local Food", 63609),
            "bakery" to Pair("Local Food", 63609),
            "food" to Pair("Local Food", 63609),
            "al baik" to Pair("Local Food", 63609),
            "jollibee" to Pair("Local Food", 63609),
            "chipotle" to Pair("Local Food", 63609),
            "nando" to Pair("Local Food", 63609),
            "canteen" to Pair("Local Food", 63609),
            "dhaba" to Pair("Local Food", 63609),
            "biryani" to Pair("Local Food", 63609),
            "shawarma" to Pair("Local Food", 63609),

            // Health & Medical
            "pharmacy" to Pair("Medical", 63664),
            "hospital" to Pair("Medical", 63664),
            "medical" to Pair("Medical", 63664),
            "apollo" to Pair("Medical", 63664),
            "1mg" to Pair("Medical", 63664),
            "pharmeasy" to Pair("Medical", 63664),
            "netmeds" to Pair("Medical", 63664),
            "practo" to Pair("Medical", 63664),

            // Fitness
            "gym" to Pair("Gym & Fitness", 63335),
            "fitness" to Pair("Gym & Fitness", 63335),
            "cult.fit" to Pair("Gym & Fitness", 63335),
            "cult fit" to Pair("Gym & Fitness", 63335),

            // Education
            "udemy" to Pair("Education", 983342),
            "coursera" to Pair("Education", 983342),
            "unacademy" to Pair("Education", 983342),
            "byju" to Pair("Education", 983342),
            "school" to Pair("Education", 983342),
            "college" to Pair("Education", 983342),
            "tuition" to Pair("Education", 983342),
            "education" to Pair("Education", 983342),

            // Travel & Stay
            "flight" to Pair("Travel", 63346),
            "makemytrip" to Pair("Travel", 63346),
            "goibibo" to Pair("Travel", 63346),
            "cleartrip" to Pair("Travel", 63346),
            "indigo" to Pair("Travel", 63346),
            "air india" to Pair("Travel", 63346),
            "travel" to Pair("Travel", 63346),

            // Lifestyle / Housing
            "rent" to Pair("Rent", 63477),
            "party" to Pair("Party", 63013),
            "club" to Pair("Party", 63013),
            "pub" to Pair("Party", 63013),
            "charity" to Pair("Gifts & Charity", 983707),
            "donation" to Pair("Gifts & Charity", 983707),
            "subscription" to Pair("Subscriptions", 62878),

            // Income signals
            "salary" to Pair("Salary", 983128),
            "payroll" to Pair("Salary", 983128),
            "stipend" to Pair("Salary", 983128),
            "freelance" to Pair("Freelance", 983750),
            "upwork" to Pair("Freelance", 983750),
            "interest" to Pair("Interest", 983336),
            "dividend" to Pair("Investment", 983636),
            "investment" to Pair("Investment", 983636),
            "groww" to Pair("Investment", 983636),
            "zerodha" to Pair("Investment", 983636),
            "upstox" to Pair("Investment", 983636),
            "refund" to Pair("Refund", 983294),
            "reversed" to Pair("Refund", 983294),
            "gift" to Pair("Gift", 63002)
        )
    }

    // Simple LRU-style dedup: keeps last 50 notification keys.
    // No Handler timers — entries are evicted by insertion order.
    private val recentlyProcessed = LinkedHashSet<String>()
    private val maxRecentSize = 50

    // ── Analytics ──

    /**
     * Privacy-safe parser analytics.
     *
     * Logs one of: parse_success | parse_ignored | parse_failed
     *
     * NEVER logs: message text, amounts, merchant names, account numbers.
     * Only logs categorical/technical metadata: event name, country code,
     * source package (which app the SMS came from), parser name, reason code.
     *
     * Wrapped in try/catch — analytics must NEVER crash the parser.
     */
    private fun logParserEvent(
        eventName: String,
        countryCode: String,
        sourcePkg: String,
        parserUsed: String = "india",
        reasonCode: String = ""
    ) {
        try {
            val analytics = FirebaseAnalytics.getInstance(applicationContext)
            val params = Bundle().apply {
                putString("country_code", countryCode.take(5))
                // Truncate to last 40 chars to keep param values short in BigQuery
                putString("source_pkg", if (sourcePkg.length > 40) sourcePkg.takeLast(40) else sourcePkg)
                putString("parser_used", parserUsed.take(20))
                if (reasonCode.isNotEmpty()) putString("reason_code", reasonCode.take(20))
            }
            analytics.logEvent(eventName, params)
        } catch (e: Exception) {
            Log.w(TAG, "⚠️ Analytics log failed (non-critical): ${e.message}")
        }
    }

    override fun onCreate() {
        super.onCreate()
        Log.d(TAG, "✅ NotificationListener created (OS-managed)")
        // Pre-load the global parser registry from bundled assets.
        // This is non-fatal: if the asset is missing, GlobalParserRegistry stays empty
        // and the global branch is simply never reached.
        try {
            GlobalParserRegistry.instance.loadFromAssets(applicationContext)
            Log.d(TAG, "✅ GlobalParserRegistry loaded ${GlobalParserRegistry.instance.ruleCount} rule(s)")
        } catch (e: Exception) {
            Log.w(TAG, "⚠️ GlobalParserRegistry load failed (non-critical): ${e.message}")
        }
    }

    override fun onListenerConnected() {
        super.onListenerConnected()
        Log.d(TAG, "✅ Listener connected — monitoring SMS notifications")
        migrateOldPrefs()
    }

    /**
     * One-time migration: copy txn_/pending_ entries from the old "buddy_prefs"
     * file to "FlutterSharedPreferences" with the "flutter." prefix so Flutter
     * can read them. This handles any transactions that were saved before the fix.
     */
    private fun migrateOldPrefs() {
        try {
            val oldPrefs = getSharedPreferences("buddy_prefs", Context.MODE_PRIVATE)
            val oldAll = oldPrefs.all
            if (oldAll.isEmpty()) return

            val newPrefs = getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val editor = newPrefs.edit()
            var migrated = 0

            for ((key, value) in oldAll) {
                if ((key.startsWith("txn_") || key.startsWith("pending_")) && value is String) {
                    val newKey = "${KEY_PREFIX}$key"
                    if (!newPrefs.contains(newKey)) {
                        editor.putString(newKey, value)
                        migrated++
                    }
                }
            }

            if (migrated > 0) {
                editor.apply()
                // Clear old prefs after migration
                oldPrefs.edit().clear().apply()
                Log.d(TAG, "✅ Migrated $migrated transaction(s) from old prefs to FlutterSharedPreferences")
            }
        } catch (e: Exception) {
            Log.e(TAG, "⚠️ Migration error (non-critical): ${e.message}")
        }
    }

    override fun onListenerDisconnected() {
        super.onListenerDisconnected()
        Log.d(TAG, "⚠️ Listener disconnected — requesting rebind")
        if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.N) {
            try {
                requestRebind(ComponentName(this, NotificationListener::class.java))
            } catch (e: Exception) {
                Log.e(TAG, "Failed to request rebind: ${e.message}")
            }
        }
    }

    override fun onNotificationPosted(sbn: StatusBarNotification?) {
        if (sbn == null) return

        try {
            // 1. Check if auto-detection is enabled
            val prefs = getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
            val autoDetectEnabled = prefs.getBoolean("flutter.auto_detect_transactions", true)
            if (!autoDetectEnabled) return

            val pkg = sbn.packageName

            // 2. Skip own notifications and blacklisted apps (unless default SMS app)
            if (pkg == applicationContext.packageName) return
            val defaultSmsPkg = try {
                android.provider.Telephony.Sms.getDefaultSmsPackage(this)
            } catch (_: Exception) { null }
            val isDefaultSms = defaultSmsPkg != null && defaultSmsPkg.equals(pkg, ignoreCase = true)
            if (BLACKLISTED_APPS.contains(pkg) && !isDefaultSms) return

            // 3. Only process SMS/messaging apps and known financial apps
            if (!isFromFinancialApp(pkg)) return

            // 4. Extract notification text (combining all potential OEM fields: bigText, textLines, text, subText)
            val extras = sbn.notification.extras
            val title = extras.getCharSequence("android.title")?.toString() ?: ""
            val text = extras.getCharSequence("android.text")?.toString() ?: ""
            val bigText = extras.getCharSequence("android.bigText")?.toString() ?: ""
            val textLines = extras.getCharSequenceArray("android.textLines")
            val linesContent = textLines?.joinToString(" ") { it.toString() } ?: ""
            val subText = extras.getCharSequence("android.subText")?.toString() ?: ""

            val content = when {
                bigText.isNotEmpty() -> bigText
                linesContent.isNotEmpty() -> linesContent
                text.isNotEmpty() -> text
                else -> subText
            }

            if (title.isEmpty() && content.isEmpty()) return

            // 5. Skip own confirmation notifications
            if (isOwnNotification(title, content)) return

            // 6. Dedup: skip if we've seen this exact notification recently
            val notificationKey = "$pkg|$title|$content"
            synchronized(recentlyProcessed) {
                if (recentlyProcessed.contains(notificationKey)) return
                recentlyProcessed.add(notificationKey)
                // Evict oldest entries if over limit
                while (recentlyProcessed.size > maxRecentSize) {
                    val first = recentlyProcessed.iterator().next()
                    recentlyProcessed.remove(first)
                }
            }

            // 7. Parse transaction — INDIA PATH FIRST (always)
            val fullText = "$title $content"
            val transaction: Transaction? = parseTransaction(fullText, pkg)

            // 7b. Global parser branch — only if:
            //     (a) India path produced nothing
            //     (b) the saved countryCode is NOT "IN" (users with no saved
            //         country default to "IN" and never reach this branch)
            //     (c) the Remote Config flag "enable_global_native_parsing" is ON
            //     (d) the country is allowed by "global_parsing_countries"
            val resolvedTransaction: Transaction? = if (transaction != null) {
                transaction
            } else {
                val buddyPrefsForCountry = getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
                val savedCountry = buddyPrefsForCountry.getString("${KEY_PREFIX}country_code", "IN") ?: "IN"

                if (savedCountry != "IN"
                    && GlobalParserRegistry.instance.isEnabled(applicationContext)
                    && GlobalParserRegistry.instance.isCountryAllowed(applicationContext, savedCountry)
                ) {
                    // Try remote-config rules if Flutter has written a newer version
                    GlobalParserRegistry.instance.checkAndApplyRemoteConfigRules(applicationContext)

                    val globalResult = GlobalParserRegistry.instance.parseForCountry(
                        fullText, pkg, savedCountry
                    )
                    if (globalResult != null) {
                        Log.d(TAG, "🌍 Global parser matched: ${globalResult.type} ${globalResult.amount} ${globalResult.currencyCode} via ${globalResult.parserUsed}")
                        // Convert GlobalBankParser.ParsedResult into the same Transaction the
                        // India path produces, reusing detectCategory for consistency.
                        val (cat, icon) = detectCategory(fullText.lowercase(), globalResult.type)
                        val isDebit = globalResult.type == "expense"
                        val note = extractCleanNote(fullText, isDebit)
                        Transaction(
                            amount = globalResult.amount,
                            type = globalResult.type,
                            category = cat,
                            icon = icon,
                            note = note,
                            dateIso = null,
                            upiRef = null,
                        )
                    } else {
                        logParserEvent("parse_failed", savedCountry, pkg, "global_native_$savedCountry", "no_match")
                        null
                    }
                } else {
                    null
                }
            }

            if (resolvedTransaction == null) return

            Log.d(TAG, "💰 Transaction detected: ${resolvedTransaction.amount} ${resolvedTransaction.type} (${resolvedTransaction.category})")

            // 8. Generate hash and check for duplicates
            val hash = generateHash("$fullText|${System.currentTimeMillis()}")

            val buddyPrefs = getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            if (buddyPrefs.contains("${KEY_PREFIX}txn_$hash")) {
                Log.d(TAG, "⚠️ Duplicate hash — skipping")
                return
            }

            // 8b. Check if this exact UPI transaction was already recorded within the last 24h
            if (isExactUpiDuplicate(buddyPrefs, resolvedTransaction.upiRef)) {
                Log.d(TAG, "⚠️ Transaction with UPI ref ${resolvedTransaction.upiRef} already recorded — skipping duplicate notification")
                return
            }

            // 9. Check if a transaction with the same amount was recorded within the last 5 minutes
            val potentialDuplicate = isRecentSameAmount(buddyPrefs, resolvedTransaction.amount, resolvedTransaction.type, resolvedTransaction.upiRef)

            if (potentialDuplicate) {
                // Store as pending and ask user to confirm via notification
                storePendingTransaction(buddyPrefs, hash, resolvedTransaction, pkg)
                showDuplicateConfirmationNotification(hash, resolvedTransaction)
                Log.d(TAG, "⚠️ Same amount (${resolvedTransaction.amount}) seen within 5 minutes — asking user to confirm")
                return
            }

            // 10. Save transaction directly
            saveTransaction(buddyPrefs, hash, resolvedTransaction, pkg)
            showTransactionAddedNotification(resolvedTransaction)

            Log.d(TAG, "✅ Transaction saved to SharedPreferences (hash=$hash)")

            // Log parse_success analytics (non-PII: country code + source package + parser name).
            val countryCode = buddyPrefs.getString("${KEY_PREFIX}country_code", "IN") ?: "IN"
            // India path = "india" (the default). Global path = "global_native_{CC}".
            val parserUsed = if (transaction != null) "india" else "global_native_$countryCode"
            logParserEvent("parse_success", countryCode, pkg, parserUsed)

        } catch (e: Exception) {
            Log.e(TAG, "❌ Error processing notification: ${e.message}", e)
        }
    }

    // ── Filtering ──

    private fun isFromFinancialApp(packageName: String): Boolean {
        // Universal OEM SMS check: matches user's active default SMS app on ANY device
        try {
            val defaultSmsPkg = android.provider.Telephony.Sms.getDefaultSmsPackage(this)
            if (defaultSmsPkg != null && defaultSmsPkg.equals(packageName, ignoreCase = true)) {
                return true
            }
        } catch (_: Exception) {}

        if (FINANCIAL_APPS.contains(packageName)) return true

        // For non-India users: also accept any package listed in the GlobalParserRegistry
        // rules for the user's saved country. This is read-only and non-blocking.
        val prefs = getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
        val savedCountry = prefs.getString("${KEY_PREFIX}country_code", "IN") ?: "IN"
        if (savedCountry != "IN" && GlobalParserRegistry.instance.isEnabled(applicationContext)) {
            // The GlobalParserRegistry checks per-country package lists via parse() internally.
            // Here we do a broad check: if ANY registered country rule allows this package,
            // let the notification through. The country-specific filter in parse() will
            // reject it if it's not the user's country.
            // We also keep the broad keyword check below as a safety net.
        }

        val lower = packageName.lowercase()
        return listOf(
            // OEM/generic
            "sms", "message", "messaging", "mms",
            // Financial keywords — catches most bank/wallet apps globally
            "bank", "pay", "upi", "finance", "wallet", "credit", "card", "money",
            // India-specific (kept for India users)
            "sbi", "canara", "federal", "hdfc", "icici", "axis", "kotak", "pnb",
            "bob", "idfc", "indus", "rbl", "yesbank", "union",
            // Non-India banks/wallets (common package name fragments)
            "revolut", "wise", "transferwise", "monzo", "n26", "starling", "bunq",
            "gcash", "paymaya", "bkash", "nagad", "mpesa", "momo", "opay",
            "nubank", "nequi", "mercadopago", "bbva", "scotiabank",
            "commbank", "westpac", "anz", "nab", "asb", "bnz",
            "chase", "bofa", "wellsfargo", "citi", "usaa", "venmo", "cashapp",
            "emirates", "mashreq", "alrajhi", "stcpay", "rajhi",
            "gtbank", "zenith", "access", "kuda", "equity", "kcb",
            "fnb", "absa", "capitec", "standardbank",
            "maybank", "cimb", "rhb", "publicbank", "grab", "ovo", "gopay", "gojek",
            "kasikorn", "scb", "bangkok", "krungsri",
            "mirae", "shinhan", "kb", "woori", "hana",
            "mufg", "smbc", "rakuten", "paypay",
            "mandiri", "bca", "bri", "bni",
            "bdo", "bpi", "metrobank", "landbank",
            "vietcombank", "techcombank", "vpbank", "agribank",
        ).any { lower.contains(it) }
    }

    private fun isOwnNotification(title: String, content: String): Boolean {
        val lower = "$title $content".lowercase()
        return lower.contains("duplicate") ||
               lower.contains("transaction added") ||
               lower.contains("expense tracker") ||
               lower.contains("monitoring financial") ||
               lower.contains("possible duplicate") ||
               lower.contains("similar transaction")
    }

    // ── Parsing ──

    private fun parseTransaction(text: String, packageName: String): Transaction? {
        // Step 0: Unicode NFKD normalization (converts Mathematical Bold/Sans-Serif RCS fonts to ASCII)
        val cleanText = java.text.Normalizer.normalize(text, java.text.Normalizer.Form.NFKD)
        val lowerText = cleanText.lowercase(Locale.US)

        // Read country code once for analytics (SharedPrefs read is cheap; value is cached by OS)
        val countryCode: String by lazy {
            try {
                getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
                    .getString("${KEY_PREFIX}country_code", "IN") ?: "IN"
            } catch (_: Exception) { "IN" }
        }

        // ────────────────────────────────────────────────────────────────
        // STEP 1: Mandatory Promotional, Spam, Offer, & Request Rejection
        // ZERO EXCEPTIONS — ANY matching keyword causes immediate discard.
        // ────────────────────────────────────────────────────────────────
        for (keyword in PROMOTIONAL_AND_SPAM_KEYWORDS) {
            if (lowerText.contains(keyword)) {
                // Legitimate bank transaction alerts often include RBI-mandated fraud-reporting footers
                // like "If not done by you, call 1800... to block your card" or "SMS BLOCK to ... to block your UPI".
                // These security advisories are NOT spam/phishing attempts.
                if ((keyword == "block your" || keyword == "freeze") && isFraudReportingDisclaimer(lowerText)) {
                    continue
                }
                // Avoid matching "otp" inside merchant or reference words (e.g., "HOTPOT", "FOOTPRINT")
                if (keyword == "otp" && !Regex("""\botp\b""", RegexOption.IGNORE_CASE).containsMatchIn(cleanText)) {
                    continue
                }
                Log.d(TAG, "🚫 Rejected spam/promotional message (keyword '$keyword'): ${cleanText.take(60)}")
                // Log parse_ignored with reason: 'otp' for OTP messages, 'promo' for others.
                val reason = if (keyword == "otp" || keyword == "verification code" ||
                    keyword == "one time password" || keyword == "one-time password" ||
                    keyword == "one-time-password" || keyword == "auth code" ||
                    keyword == "security code" || keyword == "secret code" || keyword == "login code")
                    "otp" else "promo"
                logParserEvent("parse_ignored", countryCode, packageName, reasonCode = reason)
                return null
            }
        }

        // ────────────────────────────────────────────────────────────────
        // STEP 2: App classification
        // ────────────────────────────────────────────────────────────────
        val lowerPkg = packageName.lowercase()
        val defaultSmsPkg = try {
            android.provider.Telephony.Sms.getDefaultSmsPackage(this)
        } catch (_: Exception) { null }
        val isSms = SMS_APPS.contains(packageName) ||
            (defaultSmsPkg != null && defaultSmsPkg.equals(packageName, ignoreCase = true)) ||
            listOf("sms", "message", "messaging", "mms").any { lowerPkg.contains(it) }
        val isPaymentApp = PAYMENT_APPS.contains(packageName)
        val isBankApp = BANK_APPS.contains(packageName) ||
            listOf("bank", "sbi", "hdfc", "icici", "axis", "kotak", "pnb", "bob", "canara", "fedmobile", "fedbook", "idfc", "indus", "yesbank", "rbl", "union", "wallet", "credit", "card", "finance", "money", "iob", "uco", "idbi", "karnataka", "bandhan", "csb", "tmb", "dcb", "dhanlaxmi", "dbs", "digibank", "hsbc", "standard", "citibank", "baroda", "sbicard", "onecard", "slice", "jupiter", "fi money", "airtel bank", "ippb", "aubank", "simpl", "lazypay", "niyo").any { lowerPkg.contains(it) }

        // ────────────────────────────────────────────────────────────────
        // STEP 3: Debit vs Credit Action Determination
        // Must contain an explicit, completed transaction action verb.
        // ────────────────────────────────────────────────────────────────
        val hasDebitVerb = DEBIT_ACTION_PATTERN.containsMatchIn(cleanText) ||
            lowerText.contains("debited from") ||
            lowerText.contains("debited by") ||
            lowerText.contains("debited for") ||
            lowerText.contains("debited with") ||
            lowerText.contains("debited towards") ||
            lowerText.contains("debited on") ||
            lowerText.contains("debited rs") ||
            lowerText.contains("debited inr") ||
            lowerText.contains("debited ₹") ||
            lowerText.contains("has been debited") ||
            lowerText.contains("is debited") ||
            lowerText.contains("was debited") ||
            lowerText.contains("got debited") ||
            lowerText.contains("debit of") ||
            lowerText.contains("debit by") ||
            lowerText.contains("has a debit") ||
            lowerText.contains("withdrawn from") ||
            lowerText.contains("withdrawn at") ||
            lowerText.contains("withdrawn@") ||
            lowerText.contains("withdrawn @") ||
            lowerText.contains("cash withdrawn") ||
            lowerText.contains("card withdrawn") ||
            Regex("""\bwithdrawn\b""", RegexOption.IGNORE_CASE).containsMatchIn(lowerText) ||
            lowerText.contains("you paid") ||
            lowerText.contains("paid to") ||
            lowerText.contains("paid at") ||
            lowerText.contains("paid rs") ||
            lowerText.contains("paid inr") ||
            lowerText.contains("paid ₹") ||
            lowerText.contains("payment to") ||
            lowerText.contains("payment of") ||
            lowerText.contains("money sent to") ||
            lowerText.contains("purchase of") ||
            lowerText.contains("spent on") ||
            lowerText.contains("spent at") ||
            lowerText.contains("spent using") ||
            lowerText.contains("spent rs") ||
            lowerText.contains("spent inr") ||
            lowerText.contains("spent ₹") ||
            Regex("""\bspent\b""", RegexOption.IGNORE_CASE).containsMatchIn(lowerText) ||
            lowerText.contains("used for") ||
            lowerText.contains("used at") ||
            lowerText.contains("transferred to") ||
            lowerText.contains("transfer to") ||
            lowerText.contains("transfer of") ||
            lowerText.contains("sent rs") ||
            lowerText.contains("sent inr") ||
            lowerText.contains("sent ₹") ||
            lowerText.contains("auto-debited") ||
            lowerText.contains("auto debited") ||

            // Deducted verb (common in newer bank SMS)
            lowerText.contains("deducted from") ||
            lowerText.contains("deducted for") ||
            lowerText.contains("deducted by") ||
            lowerText.contains("amount deducted") ||

            // Credit card charge / utilization patterns
            lowerText.contains("charged to") ||
            lowerText.contains("charged on") ||
            lowerText.contains("charged for") ||
            lowerText.contains("utilized for") ||
            lowerText.contains("utilized at") ||
            lowerText.contains("utilized on") ||

            // ATM cash withdrawal patterns
            lowerText.contains("cash withdrawal") ||
            lowerText.contains("withdrawal of") ||
            lowerText.contains("withdrawal from") ||
            lowerText.contains("withdrawal at") ||

            // Mandate / Standing Instruction / Auto-pay execution
            lowerText.contains("successfully executed") ||
            lowerText.contains("mandate executed") ||
            lowerText.contains("si executed") ||
            (lowerText.contains("mandate") && lowerText.contains("executed")) ||
            (lowerText.contains("standing instruction") && lowerText.contains("executed")) ||
            lowerText.contains("auto pay") ||
            lowerText.contains("autopay") ||

            // Successfully transferred
            lowerText.contains("successfully transferred") ||
            lowerText.contains("successfully debited") ||

            // Transaction-of / txn-of patterns (card alerts)
            (lowerText.contains("txn of") && (lowerText.contains("card") || lowerText.contains("a/c") || lowerText.contains("account"))) ||
            (lowerText.contains("transaction of") && (lowerText.contains("card") || lowerText.contains("a/c") || lowerText.contains("account")))

        val hasCreditVerb = CREDIT_ACTION_PATTERN.containsMatchIn(text) ||
            lowerText.contains("credited to") ||
            lowerText.contains("credited with") ||
            lowerText.contains("credited by") ||
            lowerText.contains("credited for") ||
            lowerText.contains("credit of") ||
            lowerText.contains("credit by") ||
            lowerText.contains("credited in") ||
            lowerText.contains("credited into") ||
            lowerText.contains("credited rs") ||
            lowerText.contains("credited inr") ||
            lowerText.contains("credited ₹") ||
            lowerText.contains("has been credited") ||
            lowerText.contains("is credited") ||
            lowerText.contains("was credited") ||
            lowerText.contains("got credited") ||
            lowerText.contains("has a credit") ||
            lowerText.contains("deposited to") ||
            lowerText.contains("deposited in") ||
            lowerText.contains("deposited into") ||
            lowerText.contains("deposited with") ||
            lowerText.contains("received from") ||
            lowerText.contains("received in") ||
            lowerText.contains("received rs") ||
            lowerText.contains("received inr") ||
            lowerText.contains("received ₹") ||
            lowerText.contains("you received") ||
            // Guard: "received" must indicate money receipt, NOT "received your application/request/document"
            (lowerText.contains("received") && lowerText.contains("from") &&
                !lowerText.contains("received your") &&
                !lowerText.contains("received application") &&
                !lowerText.contains("received request") &&
                !lowerText.contains("received document") &&
                !lowerText.contains("at branch")) ||
            Regex("""\bsent\s+you\s*(?:rs\.?|inr|₹)""", RegexOption.IGNORE_CASE).containsMatchIn(lowerText) ||
            Regex("""\bpaid\s+you\s*(?:rs\.?|inr|₹)""", RegexOption.IGNORE_CASE).containsMatchIn(lowerText) ||
            lowerText.contains("refund of") ||
            lowerText.contains("refunded to") ||
            lowerText.contains("refund received") ||
            lowerText.contains("refund from") ||
            lowerText.contains("reversal of") ||
            lowerText.contains("reversed to") ||
            lowerText.contains("amount reversed") ||
            lowerText.contains("cashback of") ||
            lowerText.contains("cashback received") ||
            lowerText.contains("salary credited")

        // If it doesn't describe money being debited or credited, it is NOT a transaction.
        if (!hasDebitVerb && !hasCreditVerb) {
            logParserEvent("parse_ignored", countryCode, packageName, reasonCode = "no_verb")
            return null
        }

        // ────────────────────────────────────────────────────────────────
        // STEP 4: Source Verification & Anti-Spam Gate
        // - For SMS: Bank SMS in India ALWAYS has an account number (A/c XX1549),
        //   a balance indicator (Bal-Rs.60001), a card number, or a UPI/UTR/RRN reference.
        // - For Payment Apps (Google Pay, PhonePe, Paytm): Must have an explicit
        //   past-tense confirmed action ("you paid", "paid to", "received from", etc.)
        // - For Bank Apps: Must have account, balance, or explicit transaction text.
        // ────────────────────────────────────────────────────────────────
        val hasAccount = ACCOUNT_PATTERN.containsMatchIn(cleanText)
        val hasBalance = BALANCE_PATTERN.containsMatchIn(cleanText)
        val hasUpiRef = UPI_REF_PATTERN.containsMatchIn(cleanText)

        if (isSms || isBankApp) {
            // Authentic bank SMS/alerts must have at least one banking identifier
            val hasBankIdentifier = hasAccount || hasBalance || hasUpiRef ||
                lowerText.contains("a/c") || lowerText.contains("acct") || lowerText.contains("account") ||
                lowerText.contains("card") || lowerText.contains("bank") ||
                lowerText.contains("upi") || lowerText.contains("imps") ||
                lowerText.contains("neft") || lowerText.contains("rtgs") ||
                lowerText.contains("vpa") || lowerText.contains("pos") ||
                lowerText.contains("atm") || lowerText.contains("ref no") ||
                lowerText.contains("ref:") || lowerText.contains("utr") ||
                lowerText.contains("rrn") || lowerText.contains("txn id") ||
                listOf("sbi", "hdfc", "icici", "axis", "kotak", "pnb", "bob", "canara", "federal", "fedalert", "idfc", "indusind", "rbl", "yes bank", "union bank", "indian bank", "central bank", "iob", "indian overseas", "uco bank", "idbi", "karnataka bank", "bandhan", "csb", "catholic syrian", "tmb", "tamilnad", "dcb bank", "dhanlaxmi", "dbs bank", "digibank", "hsbc", "standard chartered", "citi", "au bank", "au small", "equitas", "ujjivan", "south indian", "karur vysya", "kvb", "lakshmi vilas", "sbi card", "okaxis", "okhdfcbank", "oksbi", "okicici", "mandate", "onecard", "slice", "jupiter", "fi money", "cred", "airtel bank", "ippb", "aubank", "simpl", "lazypay", "niyo").any { lowerText.contains(it) }
            if (!hasBankIdentifier) {
                Log.d(TAG, "🚫 Ignored message without banking identifier: ${cleanText.take(60)}")
                logParserEvent("parse_ignored", countryCode, packageName, reasonCode = "no_bank_id")
                return null
            }
        } else if (isPaymentApp) {
            // Reject any chat / message / conversation notifications from payment apps (e.g. Paytm Chat, GPay messaging)
            if (lowerText.contains("message") || lowerText.contains("chat") || lowerText.contains("typing") || lowerText.contains("unread")) {
                Log.d(TAG, "🚫 Ignored chat/message from payment app: ${cleanText.take(60)}")
                logParserEvent("parse_ignored", countryCode, packageName, reasonCode = "chat_message")
                return null
            }

            // Payment apps (GPay, PhonePe, Paytm) send lots of promo notifications.
            // Require explicit payment receipt phrases:
            val isExplicitPaymentReceipt =
                lowerText.contains("you paid") ||
                lowerText.contains("paid to") ||
                lowerText.contains("payment to") ||
                lowerText.contains("payment of") ||
                lowerText.contains("money sent to") ||
                lowerText.contains("you received") ||
                lowerText.contains("received from") ||
                (lowerText.contains("received") && lowerText.contains("from") &&
                    !lowerText.contains("received your") &&
                    !lowerText.contains("received application") &&
                    !lowerText.contains("at branch")) ||
                Regex("""\bsent\s+you\s*(?:rs\.?|inr|₹)""", RegexOption.IGNORE_CASE).containsMatchIn(lowerText) ||
                Regex("""\bpaid\s+you\s*(?:rs\.?|inr|₹)""", RegexOption.IGNORE_CASE).containsMatchIn(lowerText) ||
                (lowerText.contains("cashback credited") && (lowerText.contains("bank") || lowerText.contains("account")))

            if (!isExplicitPaymentReceipt) {
                Log.d(TAG, "🚫 Ignored payment app notification without confirmed receipt action: ${cleanText.take(60)}")
                logParserEvent("parse_ignored", countryCode, packageName, reasonCode = "no_verb")
                return null
            }
        }

        // Determine direction: Credit takes precedence if both credit and debit verbs exist (e.g. refund/cashback)
        val isDebit = if (hasCreditVerb && !hasDebitVerb) {
            false
        } else if (hasDebitVerb && !hasCreditVerb) {
            true
        } else {
            if (lowerText.contains("refund") || lowerText.contains("credited") ||
                (lowerText.contains("received") && !lowerText.contains("has been received") && !lowerText.contains("is received") && !lowerText.contains("payment of") && !lowerText.contains("received with thanks")) ||
                lowerText.contains("reversal")) {
                false
            } else {
                true
            }
        }

        // ────────────────────────────────────────────────────────────────
        // STEP 5: Amount Extraction (Balance-Excluded & Limit-Masked)
        // Never capture the bank balance or credit limit as the transaction amount!
        // ────────────────────────────────────────────────────────────────
        val textWithoutLimits = CREDIT_LIMIT_CLAUSE.replace(cleanText, " ")
        val allAmounts = AMOUNT_PATTERN.findAll(textWithoutLimits).toList()
        if (allAmounts.isEmpty()) {
            logParserEvent("parse_ignored", countryCode, packageName, reasonCode = "no_amount")
            return null
        }

        val balanceMatches = BALANCE_PATTERN.findAll(textWithoutLimits).toList()

        // Exclude amounts that fall within any balance regex match span
        val transactionAmounts = allAmounts.filter { amountMatch ->
            balanceMatches.none { balMatch ->
                val aStart = amountMatch.range.first
                val aEnd = amountMatch.range.last
                val bStart = balMatch.range.first
                val bEnd = balMatch.range.last
                !(aEnd < bStart || aStart > bEnd)
            }
        }

        if (transactionAmounts.isEmpty()) {
            Log.d(TAG, "🚫 Only balance amount found, no transaction amount in: ${cleanText.take(60)}")
            logParserEvent("parse_ignored", countryCode, packageName, reasonCode = "no_amount")
            return null
        }

        // Use the first valid non-balance amount
        val targetMatch = transactionAmounts.first()
        val amountStr = (targetMatch.groupValues.getOrNull(1)?.ifEmpty { "" } ?: "")
            .ifEmpty { targetMatch.groupValues.getOrNull(2)?.ifEmpty { "" } ?: "" }
            .ifEmpty { targetMatch.groupValues.getOrNull(3)?.ifEmpty { "" } ?: "" }
            .replace(",", "")
            .trim()
        val amount = amountStr.toDoubleOrNull() ?: run {
            logParserEvent("parse_failed", countryCode, packageName, reasonCode = "invalid_amount")
            return null
        }
        if (amount <= 0.0 || amount > 10000000.0) {
            logParserEvent("parse_failed", countryCode, packageName, reasonCode = "invalid_amount")
            return null
        }

        val type = if (isDebit) "expense" else "income"
        val (category, icon) = detectCategory(lowerText, type)

        // Extract clean note for ATM/cash withdrawals, sender or recipient
        var note = cleanText.take(100)
        val atmMatch = Regex("""(?:withdrawn\s*[@at]|cash\s+withdrawal\s+at)\s+([A-Za-z0-9\s_-]+?)(?:\s+on|\s+at|\s+bal|\s+ref|\s*\.|\s*$)""", RegexOption.IGNORE_CASE).find(cleanText)
        if (atmMatch != null) {
            val location = cleanMerchantString(atmMatch.groupValues[1])
            if (location.isNotEmpty()) {
                note = "Cash Withdrawal ($location)"
            }
        } else if (!isDebit) {
            val fromMatch = Regex("""from\s+([A-Za-z0-9\s._@-]+?)(?:\s*;|\s+upi|\s+ref|\s+bal|\s+on|\s*\.|\s*$)""", RegexOption.IGNORE_CASE).find(cleanText)
            if (fromMatch != null) {
                val rawSender = cleanMerchantString(fromMatch.groupValues[1])
                if (rawSender.isNotEmpty() && !rawSender.equals("account", ignoreCase = true) && !rawSender.equals("a/c", ignoreCase = true)) {
                    val displaySender = if (rawSender.all { it.isLowerCase() }) rawSender.replaceFirstChar { it.uppercase() } else rawSender
                    note = "Received from $displaySender"
                }
            }
        } else {
            val toMatch = Regex("""(?:to|transfer\s+to|trf\s+to|paid\s+to)\s+([A-Za-z0-9\s._@-]+?)(?:\s*;|\s+upi|\s+ref|\s+bal|\s+on|\s*\.|\s*$)""", RegexOption.IGNORE_CASE).find(cleanText)
            if (toMatch != null) {
                val rawRecipient = cleanMerchantString(toMatch.groupValues[1])
                if (rawRecipient.isNotEmpty() && !rawRecipient.equals("account", ignoreCase = true) && !rawRecipient.equals("a/c", ignoreCase = true)) {
                    val displayRecipient = if (rawRecipient.all { it.isLowerCase() }) rawRecipient.replaceFirstChar { it.uppercase() } else rawRecipient
                    note = "Paid to $displayRecipient"
                }
            }
        }

        // Extract UPI / Reference ID if present
        val upiMatch = UPI_REF_PATTERN.find(cleanText)
        val upiRef = upiMatch?.value?.replace(Regex("""^[^\d]*"""), "")?.trim()

        // Extract transaction date if explicitly formatted in SMS (e.g. "on 19/09/26" or "on 19-09-2026")
        var transactionDateIso: String? = null
        val dateMatch = Regex("""\bon\s+(\d{1,2}[/-]\d{1,2}[/-]\d{2,4})\b""", RegexOption.IGNORE_CASE).find(cleanText)
        if (dateMatch != null) {
            try {
                val rawDate = dateMatch.groupValues[1].replace("-", "/")
                val parts = rawDate.split("/")
                val day = parts[0].toInt()
                val month = parts[1].toInt()
                var year = parts[2].toInt()
                if (year < 100) year += 2000
                val cal = Calendar.getInstance(TimeZone.getTimeZone("UTC")).apply {
                    set(year, month - 1, day, 12, 0, 0)
                    set(Calendar.MILLISECOND, 0)
                }
                transactionDateIso = SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", Locale.US).apply {
                    timeZone = TimeZone.getTimeZone("UTC")
                }.format(cal.time)
            } catch (_: Exception) {}
        }
        if (dateMatch != null) {
            try {
                val rawDate = dateMatch.groupValues[1].replace("-", "/")
                val parts = rawDate.split("/")
                val day = parts[0].toInt()
                val month = parts[1].toInt()
                var year = parts[2].toInt()
                if (year < 100) year += 2000
                val cal = Calendar.getInstance(TimeZone.getTimeZone("UTC")).apply {
                    set(year, month - 1, day, 12, 0, 0)
                    set(Calendar.MILLISECOND, 0)
                }
                transactionDateIso = SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", Locale.US).apply {
                    timeZone = TimeZone.getTimeZone("UTC")
                }.format(cal.time)
            } catch (_: Exception) {}
        }

        return Transaction(amount, type, category, icon, note, transactionDateIso, upiRef)
    }

    /**
     * Detects category by scanning for known merchant names in the message.
     * Maps directly to Buddy 2.0 categories and IconHelper codepoints.
     */
    private fun detectCategory(text: String, type: String): Pair<String, Int> {
        val incomeCategories = setOf(
            "Salary", "Freelance", "Business", "Investment",
            "Interest", "Refund", "Gift", "Cashback", "Rental Income"
        )

        // Check merchant mapping first (most accurate)
        for ((merchant, categoryPair) in MERCHANT_CATEGORY_MAP) {
            if (text.contains(merchant)) {
                if (type == "income") {
                    if (categoryPair.first in incomeCategories) {
                        return categoryPair
                    }
                    if (text.contains("refund") || text.contains("reversed")) {
                        return Pair("Refund", 983294)
                    }
                    if (text.contains("cashback")) {
                        return Pair("Cashback", 983797)
                    }
                    return Pair("Other", 983074)
                } else {
                    if (categoryPair.first !in incomeCategories) {
                        return categoryPair
                    }
                }
            }
        }

        // Fallbacks if no merchant was matched
        return if (type == "expense") {
            when {
                text.contains("bill") || text.contains("electricity") || text.contains("water") || text.contains("gas") -> Pair("Bills & Utilities", 983265)
                text.contains("recharge") -> Pair("Recharge", 983160)
                text.contains("rent") -> Pair("Rent", 63477)
                text.contains("emi") || text.contains("loan") -> Pair("Bills & Utilities", 983265)
                text.contains("fuel") || text.contains("petrol") || text.contains("diesel") || text.contains("cng") -> Pair("Fuel", 63597)
                text.contains("food") || text.contains("restaurant") || text.contains("dining") || text.contains("cafe") || text.contains("tea") || text.contains("coffee") || text.contains("dhaba") || text.contains("hotel") || text.contains("kitchen") -> Pair("Local Food", 63609)
                text.contains("shopping") || text.contains("store") || text.contains("mart") || text.contains("supermarket") || text.contains("bazaar") || text.contains("kirana") -> Pair("Amazon", 63522)
                text.contains("movie") || text.contains("cinema") || text.contains("theatre") -> Pair("Hotstar", 63584)
                text.contains("cab") || text.contains("taxi") || text.contains("auto") -> Pair("Uber", 63616)
                text.contains("metro") || text.contains("railway") || text.contains("irctc") || text.contains("train") || text.contains("bus") || text.contains("flight") -> Pair("Transport", 63155)
                text.contains("medical") || text.contains("hospital") || text.contains("pharmacy") || text.contains("clinic") || text.contains("doctor") || text.contains("chemist") -> Pair("Medical", 63664)
                else -> Pair("Other", 983074)
            }
        } else {
            when {
                text.contains("salary") || text.contains("wage") || text.contains("stipend") || text.contains("payroll") -> Pair("Salary", 983128)
                text.contains("refund") || text.contains("reversed") || text.contains("reversal") -> Pair("Refund", 983294)
                text.contains("cashback") || text.contains("reward") -> Pair("Cashback", 983797)
                text.contains("interest") -> Pair("Interest", 983336)
                text.contains("dividend") -> Pair("Investment", 983636)
                text.contains("rent") -> Pair("Rental Income", 63489)
                else -> Pair("Other", 983074)
            }
        }
    }

    /**
     * Extracts a clean merchant note for global transactions using lookahead,
     * suffix stripping, and anti-noise guards learned from industry parsers.
     */
    private fun extractCleanNote(text: String, isDebit: Boolean): String {
        // ATM / Cash withdrawal check
        val atmMatch = Regex(
            """(?:withdrawn\s*[@at]|cash\s+withdrawal\s+at)\s+([A-Za-z0-9\s_-]+?)(?:\s+on|\s+at|\s+bal|\s+ref|\s*\.|\s*$)""",
            RegexOption.IGNORE_CASE
        ).find(text)
        if (atmMatch != null) {
            val location = cleanMerchantString(atmMatch.groupValues[1])
            if (location.isNotEmpty()) return "Cash Withdrawal ($location)"
        }

        // UPI VPA with parenthesis check: VPA xyz@upi (Merchant Name)
        val vpaMatch = Regex(
            """VPA\s+[^@\s]+@[^\s]+\s*\(([^)]+)\)""",
            RegexOption.IGNORE_CASE
        ).find(text)
        if (vpaMatch != null) {
            val vpaName = cleanMerchantString(vpaMatch.groupValues[1])
            if (isValidMerchantString(vpaName)) {
                return if (isDebit) "Paid to $vpaName" else "Received from $vpaName"
            }
        }

        if (isDebit) {
            val toMatch = Regex(
                """\b(?:at|to|transfer\s+to|trf\s+to|paid\s+to|sent\s+to|towards)\s+([A-Za-z0-9&'][^,;:\n]*?)""" +
                """(?=\s+(?:on|at|via|using|with|ref|for|dated|avl|avail|available|bal|balance|txn|from|to)\b|\.(?:\s|$)|[,;:\n]|$)""",
                RegexOption.IGNORE_CASE
            ).find(text)
            if (toMatch != null) {
                val candidate = cleanMerchantString(toMatch.groupValues[1])
                if (isValidMerchantString(candidate)) {
                    val isAt = Regex("""\bat\s+""", RegexOption.IGNORE_CASE).containsMatchIn(text)
                    return if (isAt) "Paid at $candidate" else "Paid to $candidate"
                }
            }
        } else {
            val fromMatch = Regex(
                """\bfrom\s+([A-Za-z0-9&'][^,;:\n]*?)""" +
                """(?=\s+(?:on|at|via|using|with|ref|for|dated|avl|avail|available|bal|balance|txn|to)\b|\.(?:\s|$)|[,;:\n]|$)""",
                RegexOption.IGNORE_CASE
            ).find(text)
            if (fromMatch != null) {
                val candidate = cleanMerchantString(fromMatch.groupValues[1])
                if (isValidMerchantString(candidate)) {
                    return "Received from $candidate"
                }
            }
        }

        return text.take(100)
    }

    private fun cleanMerchantString(raw: String): String {
        return raw.trim()
            .replace(Regex("""\s*\(.*?\)\s*$"""), "")
            .replace(Regex("""@[a-zA-Z0-9._-]+$"""), "")
            .replace(Regex("""(\s+PVT\.?\s*LTD\.?|\s+PRIVATE\s+LIMITED)$""", RegexOption.IGNORE_CASE), "")
            .replace(Regex("""(\s+LTD\.?|\s+LIMITED)$""", RegexOption.IGNORE_CASE), "")
            .replace(Regex("""\s+Ref\s+No.*""", RegexOption.IGNORE_CASE), "")
            .replace(Regex("""\s+UPI.*""", RegexOption.IGNORE_CASE), "")
            .replace(Regex("""\s+on\s+\d{2}.*""", RegexOption.IGNORE_CASE), "")
            .replace(Regex("""\s+at\s+\d{2}:\d{2}.*""", RegexOption.IGNORE_CASE), "")
            .replace(Regex("""\s*-\s*$"""), "")
            .trim()
    }

    private fun isValidMerchantString(candidate: String): Boolean {
        if (candidate.length < 2) return false
        val lower = candidate.lowercase(Locale.US)
        val notMerchantPrefixes = listOf("your", "you", "a/c", "ac ", "acct", "account", "card", "the", "my ")
        if (notMerchantPrefixes.any { lower.startsWith(it) || lower == it.trim() }) return false
        if (candidate.all { it.isDigit() || it == '-' || it == '/' || it == '.' }) return false
        return candidate.any { it.isLetter() }
    }

    // ── Storage ──

    private fun generateHash(text: String): String {
        val digest = MessageDigest.getInstance("SHA-256")
        val hash = digest.digest(text.toByteArray())
        return hash.joinToString("") { "%02x".format(it) }
    }

    private fun isExactUpiDuplicate(prefs: android.content.SharedPreferences, upiRef: String?): Boolean {
        val cleanUpi = upiRef?.trim()?.takeIf { it.isNotEmpty() } ?: return false
        val oneDayAgo = System.currentTimeMillis() - (24 * 60 * 60 * 1000L)

        for ((key, value) in prefs.all) {
            if (key.startsWith("${KEY_PREFIX}txn_") ||
                key.startsWith("${KEY_PREFIX}pending_") ||
                key.startsWith("${KEY_PREFIX}history_")) {
                try {
                    val json = JSONObject(value as String)
                    val existingUpi = json.optString("upiRef", "").trim()
                    val txnTime = json.optLong("timestamp", 0L)
                    if (existingUpi.isNotEmpty() && cleanUpi.equals(existingUpi, ignoreCase = true) && txnTime >= oneDayAgo) {
                        return true
                    }
                } catch (_: Exception) {}
            }
        }
        return false
    }

    private fun isRecentSameAmount(
        prefs: android.content.SharedPreferences,
        amount: Double,
        type: String,
        upiRef: String?
    ): Boolean {
        // Prune old history entries older than 48h to prevent unbounded pref growth
        pruneOldHistory(prefs)

        val fiveMinutesAgo = System.currentTimeMillis() - (5 * 60 * 1000L)
        val cleanUpi = upiRef?.trim()?.takeIf { it.isNotEmpty() }

        for ((key, value) in prefs.all) {
            if (key.startsWith("${KEY_PREFIX}txn_") ||
                key.startsWith("${KEY_PREFIX}pending_") ||
                key.startsWith("${KEY_PREFIX}history_")) {
                try {
                    val json = JSONObject(value as String)
                    val txnAmount = json.getDouble("amount")
                    val txnType = json.getString("type")
                    val txnTime = json.optLong("timestamp", 0L)
                    val existingUpi = json.optString("upiRef", "").trim().takeIf { it.isNotEmpty() }

                    // If both have different non-empty UPI references, they are definitely distinct transactions
                    if (cleanUpi != null && existingUpi != null && !cleanUpi.equals(existingUpi, ignoreCase = true)) {
                        continue
                    }

                    // Match if same amount (within 1 paisa) and same type within the 5-minute window
                    if (txnType == type && kotlin.math.abs(txnAmount - amount) < 0.01 && txnTime >= fiveMinutesAgo) {
                        return true
                    }
                } catch (_: Exception) {
                    // Skip invalid entries
                }
            }
        }

        return false
    }

    private fun pruneOldHistory(prefs: android.content.SharedPreferences) {
        val twoDaysAgo = System.currentTimeMillis() - (48 * 60 * 60 * 1000)
        val editor = prefs.edit()
        var pruned = false
        for ((key, value) in prefs.all) {
            if (key.startsWith("${KEY_PREFIX}history_")) {
                try {
                    val json = JSONObject(value as String)
                    if (json.optLong("timestamp", 0L) < twoDaysAgo) {
                        editor.remove(key)
                        pruned = true
                    }
                } catch (_: Exception) {
                    editor.remove(key)
                    pruned = true
                }
            }
        }
        if (pruned) editor.apply()
    }

    private fun saveTransaction(prefs: android.content.SharedPreferences, hash: String, transaction: Transaction, source: String) {
        val isoDate = transaction.dateIso ?: SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", Locale.US).apply {
            timeZone = TimeZone.getTimeZone("UTC")
        }.format(Date())

        // Read country code to embed in the JSON so the Dart sync path can use it for analytics.
        val countryCode = try {
            prefs.getString("${KEY_PREFIX}country_code", "IN") ?: "IN"
        } catch (_: Exception) { "IN" }

        val json = JSONObject().apply {
            put("amount", transaction.amount)
            put("type", transaction.type)
            put("category", transaction.category)
            put("icon", transaction.icon)
            put("note", transaction.note)
            put("source", source)
            put("timestamp", System.currentTimeMillis())
            put("date", isoDate)
            put("country_code", countryCode)
            put("parser_used", "india")   // Kotlin parser is always the India parser
            transaction.upiRef?.let { put("upiRef", it) }
        }

        val historyJson = JSONObject().apply {
            put("amount", transaction.amount)
            put("type", transaction.type)
            put("timestamp", System.currentTimeMillis())
            transaction.upiRef?.let { put("upiRef", it) }
        }

        prefs.edit()
            .putString("${KEY_PREFIX}txn_$hash", json.toString())
            .putString("${KEY_PREFIX}history_$hash", historyJson.toString())
            .apply()

        // Directly update widget with new transaction and refresh launcher
        try {
            BuddyWidgetProvider.recordNewTransactionAndRefresh(
                applicationContext,
                transaction.amount,
                transaction.type.equals("income", ignoreCase = true),
                transaction.category,
                transaction.note ?: transaction.category,
                isAuto = true
            )
        } catch (e: Exception) {
            Log.e(TAG, "Error updating widget on notification: ${e.message}")
        }
    }

    private fun storePendingTransaction(prefs: android.content.SharedPreferences, hash: String, transaction: Transaction, source: String) {
        val isoDate = transaction.dateIso ?: SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", Locale.US).apply {
            timeZone = TimeZone.getTimeZone("UTC")
        }.format(Date())

        val json = JSONObject().apply {
            put("amount", transaction.amount)
            put("type", transaction.type)
            put("category", transaction.category)
            put("icon", transaction.icon)
            put("note", transaction.note)
            put("source", source)
            put("timestamp", System.currentTimeMillis())
            put("date", isoDate)
            transaction.upiRef?.let { put("upiRef", it) }
        }

        prefs.edit().putString("${KEY_PREFIX}pending_$hash", json.toString()).apply()
    }

    // ── Notifications ──

    /**
     * Returns the user's saved currency symbol from SharedPreferences.
     * Uses the same preferences file as DuplicateConfirmationActivity and
     * NotificationActionReceiver so all notification text is consistent.
     * Falls back to "₹" so existing Indian users see no change.
     */
    private fun getCurrencySymbol(): String {
        val prefs = getSharedPreferences(
            packageName + "_HomeWidgetPlugin", Context.MODE_PRIVATE
        )
        val sym = prefs.getString("currency_symbol", "₹") ?: "₹"
        return if (sym.isBlank()) "₹" else sym
    }

    private fun showDuplicateConfirmationNotification(hash: String, transaction: Transaction) {
        val channelId = "duplicate_confirmations"
        createNotificationChannel(channelId, "Transaction Confirmations", android.app.NotificationManager.IMPORTANCE_HIGH)

        val sym = getCurrencySymbol()
        val typeIcon = if (transaction.type == "expense") "💸" else "💰"
        val typeLabel = if (transaction.type == "expense") "Expense" else "Income"
        val formattedAmount = if (transaction.amount % 1.0 == 0.0) {
            "%.0f".format(transaction.amount)
        } else {
            "%.2f".format(transaction.amount)
        }

        val yesIntent = android.content.Intent(this, NotificationActionReceiver::class.java).apply {
            action = "ACTION_YES"
            putExtra("hash", hash)
        }
        val yesPendingIntent = android.app.PendingIntent.getBroadcast(
            this,
            hash.hashCode(),
            yesIntent,
            android.app.PendingIntent.FLAG_UPDATE_CURRENT or android.app.PendingIntent.FLAG_IMMUTABLE
        )

        val noIntent = android.content.Intent(this, NotificationActionReceiver::class.java).apply {
            action = "ACTION_NO"
            putExtra("hash", hash)
        }
        val noPendingIntent = android.app.PendingIntent.getBroadcast(
            this,
            hash.hashCode() + 1,
            noIntent,
            android.app.PendingIntent.FLAG_UPDATE_CURRENT or android.app.PendingIntent.FLAG_IMMUTABLE
        )

        val notifTitle = LocaleHelper.getString(this, R.string.notif_duplicate_detected_title, sym, formattedAmount)
        val notifContent = LocaleHelper.getString(this, R.string.notif_duplicate_detected_body, typeIcon, sym, formattedAmount, transaction.category)
        val notifBigText = LocaleHelper.getString(this, R.string.notif_duplicate_big_text, typeIcon, sym, formattedAmount, transaction.category, typeLabel)
        val actionAdd = LocaleHelper.getString(this, R.string.notif_action_add)
        val actionIgnore = LocaleHelper.getString(this, R.string.notif_action_ignore)

        val notification = androidx.core.app.NotificationCompat.Builder(this, channelId)
            .setContentTitle(notifTitle)
            .setContentText(notifContent)
            .setStyle(androidx.core.app.NotificationCompat.BigTextStyle().bigText(notifBigText))
            .setSmallIcon(android.R.drawable.ic_dialog_alert)
            .setPriority(androidx.core.app.NotificationCompat.PRIORITY_HIGH)
            .setAutoCancel(false)
            .addAction(android.R.drawable.ic_input_add, actionAdd, yesPendingIntent)
            .addAction(android.R.drawable.ic_delete, actionIgnore, noPendingIntent)
            .build()

        val notificationManager = getSystemService(Context.NOTIFICATION_SERVICE) as android.app.NotificationManager
        notificationManager.notify(hash.hashCode(), notification)
    }

    private fun showTransactionAddedNotification(transaction: Transaction) {
        val channelId = "transaction_added"
        createNotificationChannel(channelId, "Transactions Added", android.app.NotificationManager.IMPORTANCE_DEFAULT)

        val sym = getCurrencySymbol()
        val typeIcon = if (transaction.type == "expense") "💸" else "💰"
        val formattedAmount = if (transaction.amount % 1.0 == 0.0) {
            "%.0f".format(transaction.amount)
        } else {
            "%.2f".format(transaction.amount)
        }

        val notifTitle = LocaleHelper.getString(this, R.string.notif_transaction_added_title)
        val notifContent = LocaleHelper.getString(this, R.string.notif_transaction_added_body, typeIcon, sym, formattedAmount, transaction.category)

        val notification = androidx.core.app.NotificationCompat.Builder(this, channelId)
            .setContentTitle(notifTitle)
            .setContentText(notifContent)
            .setSmallIcon(android.R.drawable.ic_dialog_info)
            .setPriority(androidx.core.app.NotificationCompat.PRIORITY_DEFAULT)
            .setAutoCancel(true)
            .build()

        val notificationManager = getSystemService(Context.NOTIFICATION_SERVICE) as android.app.NotificationManager
        notificationManager.notify(System.currentTimeMillis().toInt(), notification)
    }

    private fun createNotificationChannel(channelId: String, channelName: String, importance: Int) {
        if (android.os.Build.VERSION.SDK_INT >= android.os.Build.VERSION_CODES.O) {
            val channel = android.app.NotificationChannel(channelId, channelName, importance).apply {
                setShowBadge(false)
            }
            val manager = getSystemService(Context.NOTIFICATION_SERVICE) as android.app.NotificationManager
            manager.createNotificationChannel(channel)
        }
    }

    override fun onDestroy() {
        Log.d(TAG, "🛑 NotificationListener destroyed")
        super.onDestroy()
    }

    data class Transaction(
        val amount: Double,
        val type: String,
        val category: String,
        val icon: Int,
        val note: String,
        val dateIso: String? = null,
        val upiRef: String? = null
    )
}