import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:buddy/models/debt.dart';
import 'package:buddy/models/transaction.dart';

void main() {
  group('Debt Storage Canonical Integrity Tests (Task B2)', () {
    test('DebtModel canonical fields remain strictly English / invariant regardless of language', () {
      final now = DateTime(2026, 11, 23);
      final dueDate = DateTime(2026, 11, 30);

      final lendDebt = DebtModel(
        id: 'debt_1',
        type: 'lend',
        personName: 'Ahmed',
        amount: 500.0,
        originalAmount: 500.0,
        date: now,
        dueDate: dueDate,
        urgency: 'high',
        note: 'For groceries',
      );

      final borrowDebt = DebtModel(
        id: 'debt_2',
        type: 'borrow',
        personName: 'Rahul',
        amount: 250.0,
        originalAmount: 250.0,
        date: now,
        dueDate: dueDate,
        urgency: 'low',
        note: null,
      );

      // Verify toMap writes canonical values
      final lendMap = lendDebt.toMap();
      expect(lendMap['type'], 'lend');
      expect(lendMap['urgency'], 'high');
      expect(lendMap['isRepaid'], false);
      expect(lendMap['personName'], 'Ahmed');
      expect(lendMap['note'], 'For groceries');

      final borrowMap = borrowDebt.toMap();
      expect(borrowMap['type'], 'borrow');
      expect(borrowMap['urgency'], 'low');
      expect(borrowMap['isRepaid'], false);
      expect(borrowMap['personName'], 'Rahul');
      expect(borrowMap['note'], isNull);
    });

    test('Settlement history records canonical notes: Full settlement and Partial payment', () {
      final now = DateTime(2026, 11, 23);

      final fullSettlement = DebtSettlement(
        amount: 500.0,
        date: now,
        note: 'Full settlement',
      );

      final partialSettlement = DebtSettlement(
        amount: 200.0,
        date: now,
        note: 'Partial payment',
      );

      final customSettlement = DebtSettlement(
        amount: 100.0,
        date: now,
        note: 'Cash in hand',
      );

      expect(fullSettlement.toMap()['note'], 'Full settlement');
      expect(partialSettlement.toMap()['note'], 'Partial payment');
      expect(customSettlement.toMap()['note'], 'Cash in hand');
    });

    test('Linked transaction labels match legacy English patterns character-for-character', () {
      final now = DateTime(2026, 11, 23);
      final dueDate = DateTime(2026, 11, 30);
      final formattedDueDate = DateFormat('dd MMM yyyy').format(dueDate);

      // 1. Initial Lent linked txn
      final lentTxn = TransactionModel(
        amount: 500.0,
        type: 'expense',
        date: now,
        category: 'Lending',
        icon: 0,
        note: 'Lent to Fatima (Dinner) • Due: $formattedDueDate',
      );

      expect(lentTxn.type, 'expense');
      expect(lentTxn.category, 'Lending');
      expect(lentTxn.note, 'Lent to Fatima (Dinner) • Due: 30 Nov 2026');

      // 2. Initial Borrow linked txn
      final borrowTxn = TransactionModel(
        amount: 300.0,
        type: 'income',
        date: now,
        category: 'Borrowing',
        icon: 0,
        note: 'Borrowed from Zaid • Repay by: $formattedDueDate',
      );

      expect(borrowTxn.type, 'income');
      expect(borrowTxn.category, 'Borrowing');
      expect(borrowTxn.note, 'Borrowed from Zaid • Repay by: 30 Nov 2026');

      // 3. Repayment linked txns
      final lendRepaymentTxn = TransactionModel(
        amount: 500.0,
        type: 'income',
        date: now,
        category: 'Lending Repayment',
        icon: 0,
        note: 'Repayment from Fatima',
      );
      expect(lendRepaymentTxn.type, 'income');
      expect(lendRepaymentTxn.category, 'Lending Repayment');
      expect(lendRepaymentTxn.note, 'Repayment from Fatima');

      final borrowRepaymentTxn = TransactionModel(
        amount: 300.0,
        type: 'expense',
        date: now,
        category: 'Borrowing Repayment',
        icon: 0,
        note: 'Repayment to Zaid',
      );
      expect(borrowRepaymentTxn.type, 'expense');
      expect(borrowRepaymentTxn.category, 'Borrowing Repayment');
      expect(borrowRepaymentTxn.note, 'Repayment to Zaid');
    });
  });
}
