import 'package:flutter/widgets.dart';
import 'package:buddy/services/locale_service.dart';

/// Returns the localized display name for a canonical category.
/// If the category is custom or unrecognized, returns [storedName] unchanged.
///
/// MUST be used ONLY in display widgets (Text, labels).
/// NEVER use in database keys, queries, filters, stats grouping, CSV, or Firestore!
String localizedCategoryName(BuildContext context, String storedName) {
  final l10n = context.l10n;
  switch (storedName) {
    case 'Food & Dining':
      return l10n.category_food_and_dining;
    case 'Groceries':
    case 'Grocery':
      return l10n.category_groceries;
    case 'Transport':
      return l10n.category_transport;
    case 'Fuel':
      return l10n.category_fuel;
    case 'Gym & Fitness':
      return l10n.category_gym_and_fitness;
    case 'Medical':
      return l10n.category_medical;
    case 'Education':
      return l10n.category_education;
    case 'Rent':
      return l10n.category_rent;
    case 'Bills & Utilities':
      return l10n.category_bills_and_utilities;
    case 'Recharge':
      return l10n.category_recharge;
    case 'Coffee':
      return l10n.category_coffee;
    case 'Travel':
      return l10n.category_travel;
    case 'Party':
      return l10n.category_party;
    case 'Gifts & Charity':
      return l10n.category_gifts_and_charity;
    case 'Subscriptions':
      return l10n.category_subscriptions;
    case 'Local Food':
      return l10n.category_local_food;
    case 'WiFi':
      return l10n.category_wifi;
    case 'Lending':
      return l10n.category_lending;
    case 'Salary':
      return l10n.category_salary;
    case 'Freelance':
      return l10n.category_freelance;
    case 'Business':
      return l10n.category_business;
    case 'Investment':
      return l10n.category_investment;
    case 'Interest':
      return l10n.category_interest;
    case 'Refund':
      return l10n.category_refund;
    case 'Gift':
      return l10n.category_gift;
    case 'Cashback':
      return l10n.category_cashback;
    case 'Rental Income':
      return l10n.category_rental_income;
    case 'Borrowing':
      return l10n.category_borrowing;
    case 'Other':
      return l10n.category_other;
    default:
      return storedName;
  }
}

/// Localized display string for transaction types ('income' / 'expense')
String localizedTransactionType(BuildContext context, String type) {
  final l10n = context.l10n;
  switch (type.toLowerCase()) {
    case 'income':
      return l10n.type_income;
    case 'expense':
      return l10n.type_expense;
    default:
      return type;
  }
}
