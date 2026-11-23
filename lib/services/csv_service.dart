import 'dart:io';
import 'package:csv/csv.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../models/transaction.dart';
import 'firestore_service.dart';

/// Pure CSV generation and export service for Buddy.
class CsvService {
  CsvService._();

  /// Builds an RFC-4180 compliant CSV string with UTF-8 BOM from [transactions].
  ///
  /// Columns:
  /// `Date,Time,Type,Category,Amount,Note,Source`
  /// - Date: `yyyy-MM-dd`
  /// - Time: `HH:mm`
  /// - Type: `income` or `expense` (canonical English lowercase)
  /// - Category: stored canonical name (never translated)
  /// - Amount: plain decimal with `.` and no thousands separators, always positive
  /// - Note: sanitized for formula injection
  /// - Source: notificationSource or 'auto' / 'manual'
  static String buildCsv(List<TransactionModel> transactions) {
    final csvEncoder = Csv(
      fieldDelimiter: ',',
      lineDelimiter: '\r\n',
      quoteCharacter: '"',
      quoteMode: QuoteMode.necessary,
      addBom: true,
    );

    final rows = <List<dynamic>>[];
    // Header row
    rows.add(['Date', 'Time', 'Type', 'Category', 'Amount', 'Note', 'Source']);

    for (final tx in transactions) {
      final y = tx.date.year.toString().padLeft(4, '0');
      final m = tx.date.month.toString().padLeft(2, '0');
      final d = tx.date.day.toString().padLeft(2, '0');
      final dateStr = '$y-$m-$d';

      final hr = tx.date.hour.toString().padLeft(2, '0');
      final min = tx.date.minute.toString().padLeft(2, '0');
      final timeStr = '$hr:$min';
      final type = tx.type.toLowerCase() == 'income' ? 'income' : 'expense';
      final category = sanitizeTextCell(tx.category);
      final amountStr = formatAmount(tx.amount);
      final note = sanitizeTextCell(tx.note ?? '');
      final source = sanitizeTextCell(
        tx.notificationSource ?? (tx.autoDetected ? 'auto' : 'manual'),
      );

      rows.add([dateStr, timeStr, type, category, amountStr, note, source]);
    }

    String result = csvEncoder.encode(rows);
    // Ensure every record terminates with CRLF
    if (!result.endsWith('\r\n')) {
      result += '\r\n';
    }
    return result;
  }

  /// Sanitizes text cells against CSV / formula injection (CWE-1236).
  /// Cells starting with '=', '+', '-', '@' are prefixed with a single quote "'".
  static String sanitizeTextCell(String text) {
    if (text.isEmpty) return text;
    final firstChar = text[0];
    if (firstChar == '=' || firstChar == '+' || firstChar == '-' || firstChar == '@') {
      return "'$text";
    }
    return text;
  }

  /// Plain decimal with '.' and no thousands separators, no currency symbol, always positive.
  static String formatAmount(double amount) {
    final absAmount = amount.abs();
    return absAmount.toStringAsFixed(2);
  }

  /// Fetches transactions from Firestore (optionally filtered by [dateRange]),
  /// generates the CSV file, and invokes the platform share sheet.
  ///
  /// Returns the number of transactions exported, or 0 if none found.
  static Future<int> exportTransactions({
    DateTimeRange? dateRange,
    String? shareSubject,
    String Function(int count)? shareTextBuilder,
  }) async {
    final allTransactions = await FirestoreService.instance.getAllTransactions();
    if (allTransactions.isEmpty) return 0;

    final filtered = dateRange == null
        ? allTransactions
        : allTransactions.where((tx) {
            final txDate = tx.date;
            final start = DateTime(
              dateRange.start.year,
              dateRange.start.month,
              dateRange.start.day,
            );
            final end = DateTime(
              dateRange.end.year,
              dateRange.end.month,
              dateRange.end.day,
              23,
              59,
              59,
              999,
            );
            return (txDate.isAfter(start) || txDate.isAtSameMomentAs(start)) &&
                (txDate.isBefore(end) || txDate.isAtSameMomentAs(end));
          }).toList();

    if (filtered.isEmpty) return 0;

    // Sort descending by date
    filtered.sort((a, b) => b.date.compareTo(a.date));

    final csvContent = buildCsv(filtered);
    final directory = await getApplicationDocumentsDirectory();
    final now = DateTime.now();
    final timestamp =
        '${now.year.toString().padLeft(4, '0')}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}_${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}${now.second.toString().padLeft(2, '0')}';
    final fileName = 'buddy_export_$timestamp.csv';
    final file = File('${directory.path}/$fileName');
    await file.writeAsString(csvContent, flush: true);

    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path)],
        subject: shareSubject ?? 'Buddy Transactions Export',
        text: shareTextBuilder != null
            ? shareTextBuilder(filtered.length)
            : 'Exported ${filtered.length} transactions from Buddy',
      ),
    );

    return filtered.length;
  }
}
