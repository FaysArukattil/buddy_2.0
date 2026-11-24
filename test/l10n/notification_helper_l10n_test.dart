import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:buddy/services/notification_helper.dart';
import 'package:buddy/services/locale_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('NotificationHelper Context-Free L10n Tests', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
      LocaleService.resetForTesting();
    });

    tearDown(() {
      LocaleService.resetForTesting();
    });

    test('Resolves English notification strings by default', () async {
      LocaleService.setInitializedForTesting(true);
      LocaleService.localeNotifier.value = const Locale('en');
      final l10n = await NotificationHelper.getL10nForTesting();

      expect(l10n.notif_action_yes, '✅ Yes, Add');
      expect(l10n.notif_action_no, '❌ No, Ignore');
      expect(l10n.notif_duplicate_title, '⚠️ Duplicate Transaction?');
      expect(l10n.notif_duplicate_big_title, '⚠️ Possible Duplicate');
      expect(l10n.notif_added_title, '✅ Transaction Added');
      expect(
        l10n.notif_added_big_text,
        'Your transaction has been automatically added to your expense tracker.',
      );
      expect(l10n.notif_debt_advance_summary, 'Due in 2 days');
      expect(l10n.notif_debt_due_summary_lend, 'Borrower Repayment Due');
      expect(l10n.notif_debt_due_summary_borrow, 'Lender Repayment Due');
      expect(
        l10n.notif_debt_due_title_lend('Alice'),
        '💰 Repayment Due Today: Alice',
      );
      expect(
        l10n.notif_debt_due_title_borrow('Bob'),
        '🔔 Repayment Due Today: Bob',
      );
    });

    test('Resolves Arabic notification strings in RTL context', () async {
      LocaleService.setInitializedForTesting(true);
      LocaleService.localeNotifier.value = const Locale('ar');
      final l10n = await NotificationHelper.getL10nForTesting();

      expect(l10n.notif_action_yes, '✅ نعم، أضف');
      expect(l10n.notif_action_no, '❌ لا، تجاهل');
      expect(l10n.notif_duplicate_title, '⚠️ هل المعاملة مكررة؟');
      expect(l10n.notif_duplicate_big_title, '⚠️ معاملة مكررة محتملة');
      expect(l10n.notif_added_title, '✅ تمت إضافة المعاملة');
      expect(l10n.notif_debt_advance_summary, 'مستحق خلال يومين');
      expect(l10n.notif_debt_due_summary_lend, 'استحقاق سداد المقترض');
      expect(l10n.notif_debt_due_summary_borrow, 'استحقاق سداد المقرض');
      expect(
        l10n.notif_debt_due_title_lend('Alice'),
        '💰 موعد السداد اليوم: Alice',
      );
      expect(
        l10n.notif_debt_due_title_borrow('Bob'),
        '🔔 موعد السداد اليوم: Bob',
      );
    });

    test('Resolves Hindi notification strings', () async {
      LocaleService.setInitializedForTesting(true);
      LocaleService.localeNotifier.value = const Locale('hi');
      final l10n = await NotificationHelper.getL10nForTesting();

      expect(l10n.notif_action_yes, '✅ हाँ, जोड़ें');
      expect(l10n.notif_action_no, '❌ नहीं, अनदेखा करें');
      expect(l10n.notif_duplicate_title, '⚠️ डुप्लिकेट लेनदेन?');
      expect(l10n.notif_duplicate_big_title, '⚠️ संभावित डुप्लिकेट');
      expect(l10n.notif_added_title, '✅ लेनदेन जोड़ा गया');
      expect(l10n.notif_debt_advance_summary, '2 दिनों में देय');
      expect(l10n.notif_debt_due_summary_lend, 'उधारकर्ता पुनर्भुगतान देय');
      expect(l10n.notif_debt_due_summary_borrow, 'ऋणदाता पुनर्भुगतान देय');
      expect(
        l10n.notif_debt_due_title_lend('Alice'),
        '💰 आज देय पुनर्भुगतान: Alice',
      );
      expect(
        l10n.notif_debt_due_title_borrow('Bob'),
        '🔔 आज देय पुनर्भुगतान: Bob',
      );
    });

    test('Resolves Malayalam notification strings', () async {
      LocaleService.setInitializedForTesting(true);
      LocaleService.localeNotifier.value = const Locale('ml');
      final l10n = await NotificationHelper.getL10nForTesting();

      expect(l10n.notif_action_yes, '✅ അതെ, ചേർക്കുക');
      expect(l10n.notif_action_no, '❌ അല്ല, അവഗണിക്കുക');
      expect(l10n.notif_duplicate_title, '⚠️ തനിപ്പകർപ്പ് ഇടപാടാണോ?');
      expect(l10n.notif_duplicate_big_title, '⚠️ സാധ്യമായ തനിപ്പകർപ്പ്');
      expect(l10n.notif_added_title, '✅ ഇടപാട് ചേർത്തു');
      expect(l10n.notif_debt_advance_summary, '2 ദിവസത്തിനുള്ളിൽ നൽകണം');
      expect(
        l10n.notif_debt_due_summary_lend,
        'കടം വാങ്ങിയയാളുടെ തിരിച്ചടവ് തീയതി',
      );
      expect(
        l10n.notif_debt_due_summary_borrow,
        'കടം കൊടുത്തയാളുടെ തിരിച്ചടവ് തീയതി',
      );
      expect(
        l10n.notif_debt_due_title_lend('Alice'),
        '💰 ഇന്ന് തിരിച്ചടവ് നൽകേണ്ട ദിവസം: Alice',
      );
      expect(
        l10n.notif_debt_due_title_borrow('Bob'),
        '🔔 ഇന്ന് തിരിച്ചടവ് നൽകേണ്ട ദിവസം: Bob',
      );
    });

    test('Falls back to SharedPreferences language_code in background isolates', () async {
      SharedPreferences.setMockInitialValues({'language_code': 'ar'});
      // Reset LocaleService so isInitialized is false (simulating background isolate)
      LocaleService.resetForTesting();

      final l10n = await NotificationHelper.getL10nForTesting();
      // Should match Arabic from SharedPreferences
      expect(l10n.notif_added_title, '✅ تمت إضافة المعاملة');
      expect(l10n.notif_action_yes, '✅ نعم، أضف');
    });

    test(
        'Simulates language change in main isolate and read in background isolate with reload()',
        () async {
      // 1. Main isolate changes language to Arabic
      await LocaleService.setLocale('ar');

      // 2. Simulate background isolate where LocaleService was never initialized
      LocaleService.resetForTesting();
      expect(LocaleService.isInitialized, isFalse);

      // 3. Background notification helper calls reload() and resolves SharedPreferences
      final l10n = await NotificationHelper.getL10nForTesting();

      expect(l10n.notif_added_title, '✅ تمت إضافة المعاملة');
      expect(l10n.notif_action_yes, '✅ نعم، أضف');
      expect(l10n.notif_action_no, '❌ لا، تجاهل');
    });

    test('Disabled language setting falls back to English', () async {
      // Unsupported or disabled language falls back to en
      await LocaleService.setLocale('zz');
      LocaleService.resetForTesting();
      final l10n = await NotificationHelper.getL10nForTesting();
      expect(l10n.notif_added_title, '✅ Transaction Added');
    });
  });
}
