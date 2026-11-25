import 'dart:convert';
import 'dart:io';
import 'package:csv/csv.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show compute, visibleForTesting;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import '../models/transaction.dart';
import 'csv_import/csv_models.dart';
import 'firestore_service.dart';

/// Contract for saving files directly to public Downloads directory.
abstract class DownloadsSaver {
  Future<bool> saveToDownloads({
    required String fileName,
    required List<int> bytes,
    String mimeType = 'text/csv',
  });
}

/// Android MediaStore Downloads saver (API 29+) or Storage Access Framework (SAF)
/// fallback via `FilePicker.saveFile` (API < 29). Never writes to public storage directly
/// without scoped storage on pre-Android 10.
class MethodChannelDownloadsSaver implements DownloadsSaver {
  static const MethodChannel _channel = MethodChannel('notification_channel');

  /// Optional test override for the Android SDK_INT.
  @visibleForTesting
  static int? testSdkInt;

  /// Optional test override for file_picker saveFile.
  @visibleForTesting
  static Future<Uri?> Function({
    required String fileName,
    required Uint8List bytes,
    required String mimeType,
  })? testFilePickerSaver;

  @override
  Future<bool> saveToDownloads({
    required String fileName,
    required List<int> bytes,
    String mimeType = 'text/csv',
  }) async {
    try {
      if (!Platform.isAndroid && testSdkInt == null) return false;

      final sdkInt = testSdkInt ?? await _getAndroidSdkInt();

      // On Android 10+ (API 29+), use MediaStore.Downloads
      if (sdkInt >= 29) {
        final res = await _channel.invokeMethod<Map<dynamic, dynamic>>('saveToDownloads', {
          'fileName': fileName,
          'bytes': Uint8List.fromList(bytes),
          'mimeType': mimeType,
        });
        return res?['success'] == true;
      }

      // On Android < 29, MediaStore.Downloads does not exist and public directories
      // require WRITE_EXTERNAL_STORAGE. Use Storage Access Framework (SAF) via FilePicker.
      final byteList = Uint8List.fromList(bytes);
      final saver = testFilePickerSaver;
      final uri = saver != null
          ? await saver(fileName: fileName, bytes: byteList, mimeType: mimeType)
          : await FilePicker.saveFile(
              fileName: fileName,
              bytes: byteList,
              mimeType: mimeType,
            );

      // User cancelled or file creation failed (returns null or empty URI)
      return uri != null && uri.toString().isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  static Future<int> _getAndroidSdkInt() async {
    try {
      final int? version = await _channel.invokeMethod<int>('getSdkVersion');
      return version ?? 30;
    } catch (_) {
      return 30; // Default safe fallback
    }
  }
}

/// Result of CSV export operation.
class CsvExportResult {
  final int count;
  final String fileName;
  final String localFilePath;
  final bool savedToDownloads;

  const CsvExportResult({
    required this.count,
    required this.fileName,
    required this.localFilePath,
    this.savedToDownloads = false,
  });
}

/// Pure CSV generation and export service for Buddy.
class CsvService {
  CsvService._();

  static DownloadsSaver downloadsSaver = MethodChannelDownloadsSaver();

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
  /// generates the CSV file, saves to public Downloads directory first, and returns [CsvExportResult].
  static Future<CsvExportResult> exportTransactions({
    DateTimeRange? dateRange,
    String? shareSubject,
    String Function(int count)? shareTextBuilder,
    DownloadsSaver? customSaver,
  }) async {
    List<TransactionModel> allTransactions;
    if (dateRange == null) {
      allTransactions = await FirestoreService.instance.loadFullHistory();
    } else {
      final rangeStart = DateTime(
        dateRange.start.year,
        dateRange.start.month,
        dateRange.start.day,
      );
      final rangeEndExclusive = DateTime(
        dateRange.end.year,
        dateRange.end.month,
        dateRange.end.day + 1,
      );
      await FirestoreService.instance.ensureRangeLoaded(
        rangeStart,
        rangeEndExclusive,
      );
      allTransactions = await FirestoreService.instance.getAllTransactions();
    }
    if (allTransactions.isEmpty) {
      return const CsvExportResult(count: 0, fileName: '', localFilePath: '');
    }

    final filtered = List<TransactionModel>.from(
      dateRange == null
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
            }),
    );

    if (filtered.isEmpty) {
      return const CsvExportResult(count: 0, fileName: '', localFilePath: '');
    }

    // Sort descending by date
    filtered.sort((a, b) => b.date.compareTo(a.date));

    // Offload large CSV stringification (>500 rows) to a background isolate so UI never drops frames.
    final csvContent = filtered.length > 500
        ? await compute(buildCsv, filtered)
        : buildCsv(filtered);
    final directory = await getApplicationDocumentsDirectory();
    final now = DateTime.now();
    final timestamp =
        '${now.year.toString().padLeft(4, '0')}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}_${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}${now.second.toString().padLeft(2, '0')}';
    final fileName = 'buddy_export_$timestamp.csv';
    final file = File('${directory.path}/$fileName');
    await file.writeAsString(csvContent, flush: true);

    final saver = customSaver ?? downloadsSaver;
    final saved = await saver.saveToDownloads(
      fileName: fileName,
      bytes: utf8.encode(csvContent),
      mimeType: 'text/csv',
    );

    return CsvExportResult(
      count: filtered.length,
      fileName: fileName,
      localFilePath: file.path,
      savedToDownloads: saved,
    );
  }

  /// Builds an RFC-4180 CSV string containing rejected/error rows with the
  /// standard Buddy columns plus a `Reason` column so users can fix and re-import.
  static String buildRejectedRowsCsv(List<ImportRow> rejectedRows) {
    final csvEncoder = Csv(
      fieldDelimiter: ',',
      lineDelimiter: '\r\n',
      quoteCharacter: '"',
      quoteMode: QuoteMode.necessary,
      addBom: true,
    );

    final rows = <List<dynamic>>[
      ['Date', 'Time', 'Type', 'Category', 'Amount', 'Note', 'Source', 'Reason'],
    ];

    for (final r in rejectedRows) {
      String dateStr = r.rawDate ?? '';
      if (dateStr.isEmpty && r.date != null) {
        final d = r.date!;
        dateStr =
            '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
      }

      String timeStr = r.rawTime ?? '';
      if (timeStr.isEmpty && r.hasTime && r.date != null) {
        final d = r.date!;
        timeStr =
            '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
      }

      final typeStr = r.rawType ?? r.type ?? '';
      final catStr = sanitizeTextCell(r.rawCategory ?? r.category ?? '');
      final amtStr = r.rawAmount ?? (r.amount != null ? formatAmount(r.amount!) : '');
      final noteStr = sanitizeTextCell(r.note ?? '');
      final sourceStr = sanitizeTextCell(r.source ?? '');
      final reasonStr = sanitizeTextCell(r.errors.join('; '));

      rows.add([
        dateStr,
        timeStr,
        typeStr,
        catStr,
        amtStr,
        noteStr,
        sourceStr,
        reasonStr,
      ]);
    }

    String result = csvEncoder.encode(rows);
    if (!result.endsWith('\r\n')) {
      result += '\r\n';
    }
    return result;
  }

  /// Writes rejected/error rows to a local CSV file and saves to Downloads
  /// via the same [DownloadsSaver] helper used by [exportTransactions].
  static Future<CsvExportResult> saveRejectedRows(
    List<ImportRow> rejectedRows, {
    DownloadsSaver? customSaver,
  }) async {
    if (rejectedRows.isEmpty) {
      return const CsvExportResult(count: 0, fileName: '', localFilePath: '');
    }

    final csvContent = buildRejectedRowsCsv(rejectedRows);
    final now = DateTime.now();
    final timestamp =
        '${now.year.toString().padLeft(4, '0')}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}_${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}${now.second.toString().padLeft(2, '0')}';
    final fileName = 'buddy_rejected_$timestamp.csv';
    final bytes = utf8.encode(csvContent);

    final saver = customSaver ?? downloadsSaver;
    final saved = await saver.saveToDownloads(
      fileName: fileName,
      bytes: bytes,
      mimeType: 'text/csv',
    );

    String localPath = '';
    if (!saved) {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/$fileName');
      await file.writeAsString(csvContent, flush: true);
      localPath = file.path;
    }

    return CsvExportResult(
      count: rejectedRows.length,
      fileName: fileName,
      localFilePath: localPath,
      savedToDownloads: saved,
    );
  }

  /// Builds a clean 3-row Buddy-format CSV template with UTF-8 BOM and CRLF.
  static String buildSampleCsv() {
    final csvEncoder = Csv(
      fieldDelimiter: ',',
      lineDelimiter: '\r\n',
      quoteCharacter: '"',
      quoteMode: QuoteMode.necessary,
      addBom: true,
    );
    final rows = <List<dynamic>>[
      ['Date', 'Time', 'Type', 'Category', 'Amount', 'Note', 'Source'],
      ['2026-11-01', '09:30', 'Expense', 'Coffee', '4.50', 'Morning latte', 'manual'],
      ['2026-11-02', '13:15', 'Expense', 'Groceries', '52.80', 'Weekly produce', 'manual'],
      ['2026-11-05', '10:00', 'Income', 'Salary', '2500.00', 'Monthly payroll', 'manual'],
    ];
    var result = csvEncoder.encode(rows);
    if (!result.endsWith('\r\n')) {
      result += '\r\n';
    }
    return result;
  }

  /// Saves the sample template CSV to Downloads via [DownloadsSaver], falling back to app cache.
  static Future<CsvExportResult> saveSampleCsv({
    DownloadsSaver? customSaver,
    String fileName = 'buddy_sample_import.csv',
  }) async {
    final csvContent = buildSampleCsv();
    final bytes = utf8.encode(csvContent);
    final saver = customSaver ?? downloadsSaver;
    final saved = await saver.saveToDownloads(
      fileName: fileName,
      bytes: bytes,
      mimeType: 'text/csv',
    );
    String localPath = '';
    if (!saved) {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/$fileName');
      await file.writeAsString(csvContent, flush: true);
      localPath = file.path;
    }
    return CsvExportResult(
      count: 3,
      fileName: fileName,
      localFilePath: localPath,
      savedToDownloads: saved,
    );
  }
}
