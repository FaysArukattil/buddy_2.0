package com.faysarukattil.buddy

import android.content.Context
import android.content.res.Configuration
import java.util.Locale

object LocaleHelper {
    private const val PREFS_NAME = "FlutterSharedPreferences"
    private const val KEY_LANGUAGE_CODE = "flutter.language_code"

    /**
     * Resolves the user's preferred language code from a raw string value.
     * Only "en" and "ar" are active for this release. All other codes (including "hi", "ml") fall back to "en".
     */
    fun resolveLanguageCode(rawCode: String?): String {
        return if (rawCode == "ar") "ar" else "en"
    }

    /**
     * Resolves the user's preferred language code from Flutter's SharedPreferences.
     * Only "en" and "ar" are active for this release. Defaults to "en".
     */
    fun getLanguageCode(context: Context): String {
        return try {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val code = prefs.getString(KEY_LANGUAGE_CODE, "en")
            resolveLanguageCode(code)
        } catch (_: Exception) {
            "en"
        }
    }

    /**
     * Returns a Context configured for the user's preferred locale (Arabic or English).
     * Never relies on device default locale.
     */
    fun getLocalizedContext(context: Context): Context {
        val lang = getLanguageCode(context)
        val locale = Locale(lang)
        val config = Configuration(context.resources.configuration)
        config.setLocale(locale)
        config.setLayoutDirection(locale)
        return context.createConfigurationContext(config)
    }

    /**
     * Helper to resolve localized string resource with optional format arguments.
     */
    fun getString(context: Context, resId: Int, vararg formatArgs: Any): String {
        val localizedContext = getLocalizedContext(context)
        return if (formatArgs.isNotEmpty()) {
            localizedContext.getString(resId, *formatArgs)
        } else {
            localizedContext.getString(resId)
        }
    }
}
