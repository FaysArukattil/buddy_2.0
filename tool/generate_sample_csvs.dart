// tool/generate_sample_csvs.dart
// ignore_for_file: avoid_print
import 'dart:convert';
import 'dart:io';

void main() {
  final outDir = Directory('docs/agent/test_csv_samples');
  if (!outDir.existsSync()) {
    outDir.createSync(recursive: true);
  }

  // 1. Buddy Standard Format
  final f1 = '''Date,Time,Type,Category,Amount,Note,Source
2026-11-20,10:30,expense,Groceries,45.50,Supermarket shopping,Manual
2026-11-20,13:15,expense,Food & Dining,22.00,Lunch with team,Manual
2026-11-21,09:00,income,Salary,3500.00,Monthly direct deposit,Bank
2026-11-21,16:45,expense,Transport,15.20,Metro ticket,Manual
2026-11-22,11:10,expense,Coffee,4.75,Morning latte,Manual
2026-11-22,14:20,expense,Shopping,89.99,Winter jacket,Manual
2026-11-22,19:00,expense,Entertainment,18.50,Cinema tickets,Manual
2026-11-23,08:30,expense,Fuel,55.00,Gas station,Manual
2026-11-23,12:00,income,Freelance,450.00,Client UI audit,Manual
2026-11-23,15:30,expense,Medical,35.00,Pharmacy prescription,Manual
''';
  File('${outDir.path}/format_1_buddy_standard.csv').writeAsStringSync(f1, encoding: utf8);

  // 2. Signed Amount with dd/MM/yyyy
  final f2 = '''Date,Category,Amount,Note
20/11/2026,Groceries,-45.50,Supermarket shopping
20/11/2026,Food & Dining,-22.00,Lunch with team
21/11/2026,Salary,3500.00,Monthly salary
21/11/2026,Transport,-15.20,Metro ticket
22/11/2026,Coffee,-4.75,Morning latte
22/11/2026,Investment,120.00,Stock dividend
22/11/2026,Shopping,-89.99,Winter jacket
23/11/2026,Fuel,-55.00,Gas station
23/11/2026,Freelance,450.00,Contract invoice
23/11/2026,Medical,-35.00,Pharmacy prescription
''';
  File('${outDir.path}/format_2_signed_amount_ddmmyyyy.csv').writeAsStringSync(f2, encoding: utf8);

  // 3. Separate Income and Expense Columns
  final f3 = '''Date,Category,Income,Expense,Description
2026-11-20,Groceries,,45.50,Supermarket shopping
2026-11-20,Food & Dining,,22.00,Lunch with team
2026-11-21,Salary,3500.00,,Monthly payroll
2026-11-21,Transport,,15.20,Metro ticket
2026-11-22,Coffee,,4.75,Morning latte
2026-11-22,Refund,65.00,,Returned goods refund
2026-11-22,Entertainment,,18.50,Cinema tickets
2026-11-23,Fuel,,55.00,Gas station
2026-11-23,Freelance,450.00,,Consulting gig
2026-11-23,Medical,,35.00,Doctor checkup
''';
  File('${outDir.path}/format_3_separate_income_expense.csv').writeAsStringSync(f3, encoding: utf8);

  // 4. Debit / Credit with Type Words
  final f4 = '''Date,Category,Amount,Flow,Narration
2026-11-20,Groceries,45.50,Debit,Supermarket shopping
2026-11-20,Food & Dining,22.00,Debit,Lunch with team
2026-11-21,Salary,3500.00,Credit,Monthly payroll
2026-11-21,Transport,15.20,Debit,Metro ticket
2026-11-22,Coffee,4.75,Debit,Morning latte
2026-11-22,Refund,65.00,Credit,Online refund
2026-11-22,Entertainment,18.50,Debit,Movie streaming
2026-11-23,Fuel,55.00,Debit,Gas station refill
2026-11-23,Freelance,450.00,Credit,Design project
2026-11-23,Medical,35.00,Debit,Dentist visit
''';
  File('${outDir.path}/format_4_debit_credit_type_words.csv').writeAsStringSync(f4, encoding: utf8);

  // 5. Arabic Headers in Windows-1256 Encoding
  // Encode to Windows-1256 bytes using CP1256 table
  const cp1256Table = [
    0x20ac, 0x67e, 0x201a, 0x192, 0x201e, 0x2026, 0x2020, 0x2021, 0x2c6, 0x2030, 0x679, 0x2039, 0x152, 0x686, 0x698, 0x688,
    0x6af, 0x2018, 0x2019, 0x201c, 0x201d, 0x2022, 0x2013, 0x2014, 0x6a9, 0x2122, 0x691, 0x203a, 0x153, 0x200c, 0x200d, 0x6ba,
    0xa0, 0x60c, 0xa2, 0xa3, 0xa4, 0xa5, 0xa6, 0xa7, 0xa8, 0xa9, 0x6be, 0xab, 0xac, 0xad, 0xae, 0xaf,
    0xb0, 0xb1, 0xb2, 0xb3, 0xb4, 0xb5, 0xb6, 0xb7, 0xb8, 0xb9, 0x61b, 0xbb, 0xbc, 0xbd, 0xbe, 0x61f,
    0x6c1, 0x621, 0x622, 0x623, 0x624, 0x625, 0x626, 0x627, 0x628, 0x629, 0x62a, 0x62b, 0x62c, 0x62d, 0x62e, 0x62f,
    0x630, 0x631, 0x632, 0x633, 0x634, 0x635, 0x636, 0xd7, 0x637, 0x638, 0x639, 0x63a, 0x640, 0x641, 0x642, 0x643,
    0xe0, 0x644, 0xe2, 0x645, 0x646, 0x647, 0x648, 0xe7, 0xe8, 0xe9, 0xea, 0xeb, 0x649, 0x64a, 0xee, 0xef,
    0x64b, 0x64c, 0x64d, 0x64e, 0xf4, 0x64f, 0x650, 0xf7, 0x651, 0xf9, 0x652, 0xfb, 0xfc, 0x200e, 0x200f, 0x6d2
  ];
  final cp1256Rev = <int, int>{};
  for (int i = 0; i < 128; i++) {
    cp1256Rev[cp1256Table[i]] = 0x80 + i;
  }

  final f5Text = '''التاريخ,المبلغ,الفئة,النوع,الوصف
2026-11-20,45.50,Groceries,مصروف,شراء بقالة
2026-11-20,22.00,Food & Dining,مصروف,وجبة غداء
2026-11-21,3500.00,Salary,دخل,راتب شهري
2026-11-21,15.20,Transport,مصروف,تذكرة مواصلات
2026-11-22,4.75,Coffee,مصروف,قهوة صباحية
2026-11-22,120.00,Investment,دخل,أرباح استثمار
2026-11-22,89.99,Shopping,مصروف,ملابس شتوية
2026-11-23,55.00,Fuel,مصروف,محطة وقود
2026-11-23,450.00,Freelance,دخل,مشروع برمجي
2026-11-23,35.00,Medical,مصروف,أدوية صيدلية
''';
  // Use UTF-8 for source, but generate CP1256 sample bytes
  final f5Bytes = <int>[];
  for (final char in f5Text.codeUnits) {
    if (char < 128) {
      f5Bytes.add(char);
    } else if (cp1256Rev.containsKey(char)) {
      f5Bytes.add(cp1256Rev[char]!);
    } else {
      f5Bytes.add(0x3f); // '?'
    }
  }
  File('${outDir.path}/format_5_arabic_windows1256.csv').writeAsBytesSync(f5Bytes);

  // 6. Arabic Headers in UTF-8 with BOM
  final f6Text = '''التاريخ,الوقت,المبلغ,الفئة,النوع,بيان
2026-11-20,10:30,45.50,Groceries,مصروف,شراء بقالة
2026-11-20,13:15,22.00,Food & Dining,مصروف,وجبة غداء
2026-11-21,09:00,3500.00,Salary,دخل,راتب شهري
2026-11-21,16:45,15.20,Transport,مصروف,تذكرة مواصلات
2026-11-22,11:10,4.75,Coffee,مصروف,قهوة صباحية
2026-11-22,14:20,89.99,Shopping,مصروف,ملابس شتوية
2026-11-22,19:00,18.50,Entertainment,مصروف,سينما
2026-11-23,08:30,55.00,Fuel,مصروف,محطة وقود
2026-11-23,12:00,450.00,Freelance,دخل,مشروع برمجي
2026-11-23,15:30,35.00,Medical,مصروف,أدوية صيدلية
''';
  final f6Bytes = [0xEF, 0xBB, 0xBF, ...utf8.encode(f6Text)];
  File('${outDir.path}/format_6_arabic_utf8_bom.csv').writeAsBytesSync(f6Bytes);

  // 7. Semicolon with Comma Decimals
  final f7 = '''Date;Category;Amount;Type;Note
20/11/2026;Groceries;45,50;expense;Supermarket shopping
20/11/2026;Food & Dining;22,00;expense;Lunch with team
21/11/2026;Salary;3.500,00;income;Monthly payroll
21/11/2026;Transport;15,20;expense;Metro ticket
22/11/2026;Coffee;4,75;expense;Morning latte
22/11/2026;Investment;120,00;income;Stock dividend
22/11/2026;Shopping;89,99;expense;Winter jacket
23/11/2026;Fuel;55,00;expense;Gas station
23/11/2026;Freelance;450,00;income;Consulting gig
23/11/2026;Medical;35,00;expense;Doctor checkup
''';
  File('${outDir.path}/format_7_semicolon_comma_decimals.csv').writeAsStringSync(f7, encoding: utf8);

  // 8. Preamble Metadata and Trailing Totals
  final f8 = '''Buddy Financial Export
Report Generated on: 2026-11-24
Account: Primary Checking
Date,Category,Amount,Type,Note
2026-11-20,Groceries,45.50,expense,Supermarket shopping
2026-11-20,Food & Dining,22.00,expense,Lunch with team
2026-11-21,Salary,3500.00,income,Monthly salary
2026-11-21,Transport,15.20,expense,Metro ticket
2026-11-22,Coffee,4.75,expense,Morning latte
2026-11-22,Shopping,89.99,expense,Winter jacket
2026-11-22,Entertainment,18.50,expense,Cinema tickets
2026-11-23,Fuel,55.00,expense,Gas station
2026-11-23,Freelance,450.00,income,Contract invoice
2026-11-23,Medical,35.00,expense,Pharmacy prescription
Grand Total Summary,Transactions: 10,Net: 3664.06,,
''';
  File('${outDir.path}/format_8_preamble_and_totals.csv').writeAsStringSync(f8, encoding: utf8);

  // 9. Completely Headerless CSV
  final f9 = '''2026-11-20,45.50,Groceries,expense,Supermarket shopping
2026-11-20,22.00,Food & Dining,expense,Lunch with team
2026-11-21,3500.00,Salary,income,Monthly payroll
2026-11-21,15.20,Transport,expense,Metro ticket
2026-11-22,4.75,Coffee,expense,Morning latte
2026-11-22,89.99,Shopping,expense,Winter jacket
2026-11-22,18.50,Entertainment,expense,Cinema tickets
2026-11-23,55.00,Fuel,expense,Gas station
2026-11-23,450.00,Freelance,income,Consulting gig
2026-11-23,35.00,Medical,expense,Pharmacy prescription
''';
  File('${outDir.path}/format_9_headerless.csv').writeAsStringSync(f9, encoding: utf8);

  // 10. Synthetic Excel .xlsx file (ZIP magic bytes PK\x03\x04)
  final f10Bytes = [
    0x50, 0x4B, 0x03, 0x04, // ZIP Local File Header magic bytes
    0x14, 0x00, 0x06, 0x00, 0x08, 0x00, 0x00, 0x00,
    ...utf8.encode('[Content_Types].xml')
  ];
  File('${outDir.path}/format_10_sample_excel.xlsx').writeAsBytesSync(f10Bytes);

  // Generate README.md
  final readme = '''# Synthetic CSV Test Fixtures & Samples

This directory contains 10 standardized synthetic CSV test files used to verify the Buddy CSV import engine against diverse global banking exports.

| File | Format Description | Delimiter | Encoding | Key Verification Target |
|:---|:---|:---|:---|:---|
| `format_1_buddy_standard.csv` | Buddy Standard Schema | Comma (`,`) | UTF-8 | Baseline Buddy export parsing |
| `format_2_signed_amount_ddmmyyyy.csv` | Signed Amount with DD/MM/YYYY | Comma (`,`) | UTF-8 | Sign-based type inference (neg = expense) |
| `format_3_separate_income_expense.csv` | Separate Income & Expense columns | Comma (`,`) | UTF-8 | Two-column amount & type resolution |
| `format_4_debit_credit_type_words.csv` | Debit / Credit flow keywords | Comma (`,`) | UTF-8 | Keyword classification |
| `format_5_arabic_windows1256.csv` | Arabic headers & notes | Comma (`,`) | Windows-1256 | Legacy Windows codepage auto-detection |
| `format_6_arabic_utf8_bom.csv` | Arabic headers & notes with UTF-8 BOM | Comma (`,`) | UTF-8 BOM | Byte order mark stripping & Arabic resolution |
| `format_7_semicolon_comma_decimals.csv` | European semicolon & comma decimal | Semicolon (`;`) | UTF-8 | European decimal & separator handling |
| `format_8_preamble_and_totals.csv` | Preamble metadata + trailing total | Comma (`,`) | UTF-8 | Preamble skipping (first 10 rows) & total row filtering |
| `format_9_headerless.csv` | No headers (raw transaction data) | Comma (`,`) | UTF-8 | Cell-type heuristic column inference |
| `format_10_sample_excel.xlsx` | Excel binary workbook (`.xlsx`) | Binary ZIP | Binary | Clean user-facing rejection (`CsvExcelFileException`) |

## Generator Script
To regenerate these sample files, run:
```bash
dart run tool/generate_sample_csvs.dart
```
''';
  File('${outDir.path}/README.md').writeAsStringSync(readme, encoding: utf8);

  print('Successfully generated all 10 sample CSV fixtures and README.md in ${outDir.path}');
}
