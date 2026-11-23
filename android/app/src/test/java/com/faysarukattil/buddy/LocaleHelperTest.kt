package com.faysarukattil.buddy

import org.junit.Assert.assertEquals
import org.junit.Test

/**
 * Unit tests for LocaleHelper language code resolution.
 *
 * Verifies that:
 * 1. "en" resolves to "en"
 * 2. "ar" resolves to "ar"
 * 3. Disabled codes for this release ("hi", "ml") fall back to "en"
 * 4. Missing, blank, or unsupported codes fall back to "en"
 */
class LocaleHelperTest {

    @Test
    fun `null code resolves to english`() {
        assertEquals("en", LocaleHelper.resolveLanguageCode(null))
    }

    @Test
    fun `empty and blank code resolves to english`() {
        assertEquals("en", LocaleHelper.resolveLanguageCode(""))
        assertEquals("en", LocaleHelper.resolveLanguageCode("   "))
    }

    @Test
    fun `english code resolves to english`() {
        assertEquals("en", LocaleHelper.resolveLanguageCode("en"))
    }

    @Test
    fun `arabic code resolves to arabic`() {
        assertEquals("ar", LocaleHelper.resolveLanguageCode("ar"))
    }

    @Test
    fun `disabled codes hi and ml fall back to english`() {
        assertEquals("en", LocaleHelper.resolveLanguageCode("hi"))
        assertEquals("en", LocaleHelper.resolveLanguageCode("ml"))
    }

    @Test
    fun `unknown language codes fall back to english`() {
        assertEquals("en", LocaleHelper.resolveLanguageCode("es"))
        assertEquals("en", LocaleHelper.resolveLanguageCode("fr"))
        assertEquals("en", LocaleHelper.resolveLanguageCode("de"))
        assertEquals("en", LocaleHelper.resolveLanguageCode("zh"))
    }
}
