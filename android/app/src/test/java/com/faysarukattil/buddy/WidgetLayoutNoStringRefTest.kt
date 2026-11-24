package com.faysarukattil.buddy

import org.junit.Assert.assertTrue
import org.junit.Assert.fail
import org.junit.Test
import java.io.File

/**
 * CI guard: ensures no widget layout XML file contains android:text="@string/..."
 * or hardcoded user-visible strings.
 *
 * RemoteViews inflated by Android SystemUI/Launcher resolve layout @string/...
 * using the device locale rather than the app's chosen in-app language.
 * All user-visible text must be populated programmatically via LocaleHelper.
 */
class WidgetLayoutNoStringRefTest {

    private val allowedValues = setOf(
        "\"\"",
        "\"--\"",
        "\"0\"",
        "\"Buddy\"",
        "\"AI\""
    )

    @Test
    fun testWidgetLayoutsContainNoLanguageDependentStrings() {
        // Locate res/layout directory from test execution root
        val possibleDirs = listOf(
            File("src/main/res/layout"),
            File("app/src/main/res/layout"),
            File("android/app/src/main/res/layout")
        )
        val layoutDir = possibleDirs.firstOrNull { it.exists() && it.isDirectory }
            ?: run {
                fail("Could not locate res/layout directory in ${possibleDirs.map { it.absolutePath }}")
                return
            }

        val widgetFiles = layoutDir.listFiles { _, name -> name.startsWith("widget_") && name.endsWith(".xml") }
            ?: emptyArray()

        assertTrue("Expected to find widget XML layout files", widgetFiles.isNotEmpty())

        val violations = mutableListOf<String>()

        val textPattern = Regex("""android:text\s*=\s*"([^"]*)"""")

        for (file in widgetFiles) {
            file.useLines { lines ->
                lines.forEachIndexed { index, line ->
                    val match = textPattern.find(line)
                    if (match != null) {
                        val textVal = "\"${match.groupValues[1]}\""
                        if (match.groupValues[1].startsWith("@string/")) {
                            violations.add("${file.name}:${index + 1} has @string reference: $line")
                        } else if (!allowedValues.contains(textVal)) {
                            violations.add("${file.name}:${index + 1} has hardcoded user text: $line")
                        }
                    }
                }
            }
        }

        if (violations.isNotEmpty()) {
            fail("Found forbidden language-dependent android:text in widget layouts:\n" + violations.joinToString("\n"))
        }
    }
}
