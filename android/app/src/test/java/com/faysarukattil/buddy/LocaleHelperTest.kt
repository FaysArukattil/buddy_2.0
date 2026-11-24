package com.faysarukattil.buddy

import org.junit.Assert.assertEquals
import org.junit.Test

/**
 * Unit tests for LocaleHelper language code resolution.
 *
 * Verifies that:
 * 1. "en" resolves to "en"
 * 2. Supported languages (e.g. "ar", "hi", "ml", "ta", "te", "bn", "mr", "ur") resolve to themselves
 * 3. Null, empty, blank, or unknown codes fall back to "en"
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
    fun `supported indic and regional codes resolve to themselves`() {
        assertEquals("hi", LocaleHelper.resolveLanguageCode("hi"))
        assertEquals("ml", LocaleHelper.resolveLanguageCode("ml"))
        assertEquals("ta", LocaleHelper.resolveLanguageCode("ta"))
        assertEquals("te", LocaleHelper.resolveLanguageCode("te"))
        assertEquals("bn", LocaleHelper.resolveLanguageCode("bn"))
        assertEquals("mr", LocaleHelper.resolveLanguageCode("mr"))
        assertEquals("ur", LocaleHelper.resolveLanguageCode("ur"))
    }

    @Test
    fun `supported global language codes resolve to themselves`() {
        assertEquals("es", LocaleHelper.resolveLanguageCode("es"))
        assertEquals("fr", LocaleHelper.resolveLanguageCode("fr"))
        assertEquals("de", LocaleHelper.resolveLanguageCode("de"))
        assertEquals("ru", LocaleHelper.resolveLanguageCode("ru"))
        assertEquals("tr", LocaleHelper.resolveLanguageCode("tr"))
        assertEquals("id", LocaleHelper.resolveLanguageCode("id"))
        assertEquals("it", LocaleHelper.resolveLanguageCode("it"))
        assertEquals("zh", LocaleHelper.resolveLanguageCode("zh"))
        assertEquals("ja", LocaleHelper.resolveLanguageCode("ja"))
        assertEquals("ko", LocaleHelper.resolveLanguageCode("ko"))
        assertEquals("vi", LocaleHelper.resolveLanguageCode("vi"))
    }

    @Test
    fun `unknown language codes fall back to english`() {
        assertEquals("en", LocaleHelper.resolveLanguageCode("xx"))
        assertEquals("en", LocaleHelper.resolveLanguageCode("zz"))
        assertEquals("en", LocaleHelper.resolveLanguageCode("unsupported"))
    }
}
