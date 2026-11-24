import 'dart:convert';
import 'dart:io';
import 'package:buddy/services/csv_service.dart';
import 'package:buddy/services/firestore_service.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class ExportManager {
  static final _firestore = FirestoreService.instance;
  
  /// Delegates to [CsvService.exportTransactions] using pure RFC-4180 CSV generation with UTF-8 BOM.
  static Future<void> exportToCSV() async {
    final res = await CsvService.exportTransactions();
    if (res.count == 0) {
      throw Exception('No transactions to export');
    }
  }
  
  static Future<void> exportToJSON() async {
    try {
      final transactions = await _firestore.getAllTransactions();
      
      if (transactions.isEmpty) {
        throw Exception('No transactions to export');
      }
      
      final exportData = {
        'app': 'Buddy Expense Tracker',
        'version': '1.0',
        'exportDate': DateTime.now().toIso8601String(),
        'totalTransactions': transactions.length,
        'transactions': transactions.map((tx) => {
          'id': tx.id,
          'amount': tx.amount,
          'type': tx.type,
          'date': tx.date.toIso8601String(),
          'category': tx.category,
          'note': tx.note,
          'autoDetected': tx.autoDetected,
          'source': tx.notificationSource,
        }).toList(),
      };
      
      final directory = await getApplicationDocumentsDirectory();
      final now = DateTime.now();
      final timestamp =
          '${now.year.toString().padLeft(4, '0')}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}_${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}${now.second.toString().padLeft(2, '0')}';
      final fileName = 'buddy_export_$timestamp.json';
      final file = File('${directory.path}/$fileName');
      await file.writeAsString(jsonEncode(exportData));
      
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          subject: 'Buddy Expense Tracker JSON Export',
          text: 'Exported ${transactions.length} transactions in JSON format',
        ),
      );
    } catch (e) {
      throw Exception('Failed to export data: $e');
    }
  }

  static Future<void> exportSummaryReport(DateTime month) async {
    try {
      final allTransactions = await _firestore.getAllTransactions();
      
      // Filter by month
      final monthTransactions = allTransactions.where((tx) {
        return tx.date.year == month.year && tx.date.month == month.month;
      }).toList();
      
      if (monthTransactions.isEmpty) {
        throw Exception('No transactions for this month');
      }
      
      double totalIncome = 0;
      double totalExpense = 0;
      final Map<String, double> categoryBreakdown = {};
      
      for (final tx in monthTransactions) {
        if (tx.type == 'income') {
          totalIncome += tx.amount;
        } else {
          totalExpense += tx.amount;
          categoryBreakdown[tx.category] = (categoryBreakdown[tx.category] ?? 0) + tx.amount;
        }
      }
      
      const enMonths = [
        'January', 'February', 'March', 'April', 'May', 'June',
        'July', 'August', 'September', 'October', 'November', 'December'
      ];
      final monthStr = '${enMonths[month.month - 1]} ${month.year}';
      final yearMonthStr =
          '${month.year.toString().padLeft(4, '0')}${month.month.toString().padLeft(2, '0')}';

      final summary = {
        'month': monthStr,
        'totalIncome': totalIncome,
        'totalExpense': totalExpense,
        'netSavings': totalIncome - totalExpense,
        'transactionCount': monthTransactions.length,
        'categoryBreakdown': categoryBreakdown,
      };
      
      final directory = await getApplicationDocumentsDirectory();
      final fileName = 'buddy_summary_$yearMonthStr.json';
      final file = File('${directory.path}/$fileName');
      await file.writeAsString(jsonEncode(summary));
      
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          subject: 'Buddy Monthly Summary - $monthStr',
          text: 'Monthly financial summary for $monthStr',
        ),
      );
    } catch (e) {
      throw Exception('Failed to export summary: $e');
    }
  }
}
