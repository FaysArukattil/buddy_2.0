package com.faysarukattil.buddy

import android.content.Context
import android.content.res.Configuration
import java.util.Locale

object LocaleHelper {
    private const val PREFS_NAME = "FlutterSharedPreferences"
    private const val KEY_LANGUAGE_CODE = "flutter.language_code"

    /**
     * Set of active supported language codes.
     */
    val SUPPORTED_LANGUAGES = setOf(
        "en", "ar", "hi", "ml", "ta", "te", "bn", "mr", "ur",
        "es", "fr", "pt", "de", "ru", "tr", "id",
        "it", "zh", "ja", "ko", "vi"
    )

    /**
     * Resolves the user's preferred language code from a raw string value.
     * Checks against SUPPORTED_LANGUAGES and falls back to "en".
     */
    fun resolveLanguageCode(rawCode: String?): String {
        val trimmed = rawCode?.trim() ?: return "en"
        return if (SUPPORTED_LANGUAGES.contains(trimmed)) trimmed else "en"
    }

    /**
     * Resolves the user's preferred language code from Flutter's SharedPreferences.
     * Defaults to "en".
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
     * Returns a Context configured for the user's preferred locale.
     * Never relies on device default locale.
     */
    fun getLocalizedContext(context: Context): Context {
        val lang = getLanguageCode(context)
        val locale = when {
            lang.contains("-") -> {
                val parts = lang.split("-")
                Locale(parts[0], parts[1])
            }
            lang.contains("_") -> {
                val parts = lang.split("_")
                Locale(parts[0], parts[1])
            }
            else -> Locale(lang)
        }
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
