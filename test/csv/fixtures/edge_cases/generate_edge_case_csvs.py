#!/usr/bin/env python3
"""Generates synthetic CSV edge-case files for testing Buddy's CSV import.
All data is fake. Usage: python3 generate_edge_case_csvs.py [outdir]"""
import csv, io, os, sys, zipfile, datetime

OUT = sys.argv[1] if len(sys.argv) > 1 else "out"
os.makedirs(OUT, exist_ok=True)
BOM = "\ufeff"
HDR = ["Date", "Time", "Type", "Category", "Amount", "Note", "Source"]
SRC = "com.google.android.apps.messaging"

def arabic_digits(s):
    return "".join(chr(0x0660 + int(c)) if c.isdigit() else c for c in str(s))

def ser(cells):
    buf = io.StringIO()
    csv.writer(buf, lineterminator="").writerow(cells)
    return buf.getvalue()

cases = []   # dict(n, group, what, expect, level, line)
def add(group, what, expect, level="MUST", raw=None, count=True, dup_prev=False, **f):
    if dup_prev:
        prev = [c for c in cases if c["counted"]][-1]
        cases.append(dict(n=prev["n"], group=group, what=what, expect=expect, level=level,
                          line=prev["line"], counted=False, again=True))
        return
    n = len([c for c in cases if c["counted"]]) + 1 if count else None
    R = f"R{n:02d}" if n else "RAW"
    ar = arabic_digits(n) if n else ""
    d = f"2026-11-{1 + ((n or 1) - 1) % 23:02d}"
    t = f"{8 + ((n or 0) % 12):02d}:{((n or 0) * 7) % 60:02d}"
    cells = dict(date=d, time=t, type="expense", cat="Food & Dining",
                 amt=f"{n}.00" if n else "", note=f"[{R}] {what}", src=SRC)
    for k, v in f.items():
        cells[k] = v.format(n=n, R=R, ar=ar, d=d, t=t) if isinstance(v, str) else v
    line = raw.format(n=n, R=R, ar=ar) if raw is not None else ser(
        [cells[k] for k in ("date", "time", "type", "cat", "amt", "note", "src")])
    cases.append(dict(n=n, group=group, what=what, expect=expect, level=level,
                      line=line, counted=count))

# ---------- A. valid baselines ----------
add("A baseline", "valid expense, every field filled", "READY. expense, Food & Dining (exact match), amount n.00", date="2026-11-01", time="09:15")
add("A baseline", "valid income, Salary", "READY. income, Salary", type="income", cat="Salary")
add("A baseline", "Time column empty", "READY. date kept; time falls back to a default (see notes)", time="")
add("A baseline", "Type in capitals, category lower case with spaces", "READY. expense, Groceries (case and spaces ignored)", type="EXPENSE", cat="  groceries  ")
add("A baseline", "Type with spaces, category lower case", "READY. income, Salary", type=" Income ", cat="salary")
add("A baseline", "Type word 'debit'", "READY. expense", level="OBSERVE", type="debit")
add("A baseline", "Type word 'CR'", "READY. income", level="OBSERVE", type="CR", cat="Business")
# ---------- G. type problems ----------
add("G type", "Type empty, category Salary", "READY. income inferred from the category", level="OBSERVE", type="", cat="Salary")
add("G type", "Type empty, unknown category, positive amount", "ERROR (type unknown) or a clear 'choose type' prompt. Must not silently guess", level="OBSERVE", type="", cat="Misc stuff")
add("G type", "Type empty, negative amount", "READY. expense inferred from the minus sign, stored positive", level="OBSERVE", type="", cat="Misc stuff", amt="-{n}.00")
add("G type", "Type word 'refund' (unknown)", "ERROR (type unknown)", level="OBSERVE", type="refund")
add("G type", "Type word 'transfer'", "SKIPPED as transfer, or ERROR. Must not become an expense", level="OBSERVE", type="transfer", cat="Other")
# ---------- B. category ----------
add("B category", "Category empty (expense)", "READY. falls back to Other, with a visible notice", level="OBSERVE", cat="")
add("B category", "Note empty, amount only identifies the row", "READY. note stays empty", note="", cat="Coffee")
add("B category", "Category AND note empty", "READY. Other, empty note", level="OBSERVE", cat="", note="")
add("B category", "New custom category 'Gadgets'", "READY. 'Gadgets' created automatically (Buddy-format file)", cat="Gadgets")
add("B category", "INCOME row with expense-only category 'Rent'", "Never attached to the EXPENSE category 'Rent'. Either new income category 'Rent' or goes to the mapping sheet", type="income", cat="Rent")
add("B category", "EXPENSE row with income-only category 'Salary'", "Never attached to the INCOME category 'Salary'. Same rule", cat="Salary")
add("B category", "Alias category 'Restaurant'", "READY. maps to Food & Dining (alias) or becomes a new category", level="OBSERVE", cat="Restaurant")
add("B category", "Emoji category", "READY. custom category with the emoji kept, no crash", cat="🍕 Pizza")
add("B category", "120-character category name", "No crash. Recommended: shortened (about 40 chars) with a warning", level="OBSERVE", cat="Very long category name " * 5)
add("B category", "Category containing comma and quotes", "READY. category exactly: Gifts, \"Special\"", cat='Gifts, "Special"')
add("B category", "Category 'Transfer'", "SKIPPED as transfer, listed in the transfers list, counted", cat="Transfer")
add("B category", "Category 'Self transfer'", "SKIPPED as transfer", cat="Self transfer")
add("B category", "Category 'ATM withdrawal'", "READY. a normal expense (not a transfer)", cat="ATM withdrawal")
add("B category", "Arabic category 'طعام'", "READY. maps to Food & Dining (alias) or becomes a new category", level="OBSERVE", cat="طعام")
add("B category", "Category 'Other' exactly", "READY. Other", cat="Other")
# ---------- C. date and time ----------
add("C date", "Date as dd/MM/yyyy in an ISO file", "Mixed formats in one file. Ideal: READY 2026-11-22", level="OBSERVE", date="22/11/2026")
add("C date", "Date with the time inside the date cell", "READY. 2026-11-20 14:30", level="OBSERVE", date="2026-11-20 14:30", time="")
add("C date", "ISO-8601 with T", "READY. 2026-11-19 08:05", date="2026-11-19T08:05:00", time="")
add("C date", "Impossible date 2026-13-45", "ERROR (invalid date)", date="2026-13-45")
add("C date", "Impossible day 2026-02-31", "ERROR (invalid date)", date="2026-02-31")
add("C date", "Date cell empty", "ERROR (date missing)", date="")
add("C date", "Date is the word 'yesterday'", "ERROR (invalid date)", date="yesterday")
add("C date", "Future date 2027-03-15", "READY with a 'future date' warning", date="2027-03-15")
add("C date", "Very old date 1990-01-01", "READY (or a warning). Must not crash", level="OBSERVE", date="1990-01-01")
add("C date", "Two-digit year 22/11/26", "Ideal: READY 2026-11-22. Acceptable: clear error", level="OBSERVE", date="22/11/26")
add("C date", "Excel serial number 45992", "Ideal: READY 2025-12-01. Acceptable: clear error", level="OBSERVE", date="45992")
add("C date", "Date with spaces around it", "READY. trimmed", date=" 2026-11-18 ")
add("C date", "Date written '18 Nov 2026'", "READY. 2026-11-18", date="18 Nov 2026")
add("C date", "Date in Arabic-Indic digits", "READY. 2026-11-17", date="٢٠٢٦-١١-١٧")
add("C date", "Valid date, impossible time 25:99", "Ideal: READY with a warning, time falls back. Acceptable: clear error", level="OBSERVE", time="25:99")
add("C date", "Time written 9:5", "Ideal: READY 09:05", level="OBSERVE", time="9:5")
add("C date", "Time written 3:45 PM", "Ideal: READY 15:45", level="OBSERVE", time="3:45 PM")
add("C date", "Time written 15.45", "Ideal: READY 15:45", level="OBSERVE", time="15.45")
# ---------- D. amounts ----------
add("D amount", "Thousands with dot decimal: 1,234.56", "READY. amount 1234.56", amt="1,234.56")
add("D amount", "European style: 1.234,56", "READY. amount 1234.56 (last separator is the decimal)", amt="1.234,56")
add("D amount", "Rupee sign ₹", "READY. amount n", amt="₹{n}")
add("D amount", "'Rs. n' prefix", "READY. amount n", level="OBSERVE", amt="Rs. {n}")
add("D amount", "Parentheses negative, Type expense", "READY. expense, amount n (sign dropped)", level="OBSERVE", amt="({n}.00)")
add("D amount", "Minus sign with Type expense", "READY. expense, amount n (maybe a warning)", level="OBSERVE", amt="-{n}")
add("D amount", "Minus sign with Type income", "Ideal: ERROR or warning (negative income conflicts). Not silently positive", level="OBSERVE", type="income", cat="Salary", amt="-{n}")
add("D amount", "Plus sign", "READY. amount n", amt="+{n}")
add("D amount", "Arabic-Indic digits and ٫ decimal", "READY. amount n.50", amt="{ar}٫٥٠")
add("D amount", "Invisible RTL mark before the number", "READY. amount n (mark ignored)", level="OBSERVE", amt="\u200f{n}")
add("D amount", "Space as thousands separator, comma decimal", "READY. amount 1234.50", level="OBSERVE", amt="1\u00a0234,50")
add("D amount", "Two decimal points 12.5.3", "ERROR (invalid amount)", amt="12.5.3")
add("D amount", "Scientific notation 1e3", "Ideal: ERROR (usually a spreadsheet artifact)", level="OBSERVE", amt="1e3")
add("D amount", "Amount cell empty", "ERROR (amount missing)", amt="")
add("D amount", "Amount is text 'abc'", "ERROR (invalid amount)", amt="abc")
add("D amount", "Amount 0", "Ideal: skipped or ERROR (zero amount)", level="OBSERVE", amt="0")
add("D amount", "Amount 0.00", "Ideal: skipped or ERROR (zero amount)", level="OBSERVE", amt="0.00")
add("D amount", "Absurdly large amount 99999999999", "Ideal: ERROR or warning (amount too large)", level="OBSERVE", amt="99999999999")
add("D amount", "Three decimals 100.999", "Ideal: stored with 2 decimals (101.00)", level="OBSERVE", amt="100.999")
add("D amount", "Trailing comma, quoted '5,'", "Ideal: 5.00 or a clear error", level="OBSERVE", amt="5,")
add("D amount", "Amount 'NaN'", "ERROR (invalid amount)", amt="NaN")
add("D amount", "Amount 'Infinity'", "ERROR (invalid amount)", amt="Infinity")
# ---------- E. notes ----------
add("E note", "Multi-line note inside quotes", "READY. one transaction, not several. Newline kept or turned into a space", note="[{R}] line one\nline two\nline three")
add("E note", "Note longer than 500 characters", "READY. note cut to 500 characters, with a warning", note="[{R}] " + "long text " * 70)
add("E note", "Note from Buddy's own formula guard", "READY. note becomes =SUM(A1:A2) (apostrophe removed)", note="'=SUM(A1:A2) [{R}]")
add("E note", "Note starting with an ordinary apostrophe", "READY. note stays 'tis the season (apostrophe kept)", note="'tis the season [{R}]")
add("E note", "Note =1+1 without an apostrophe", "READY. note stays =1+1", level="OBSERVE", note="=1+1 [{R}]")
add("E note", "Arabic, Malayalam and emoji in the note", "READY. all text intact", note="[{R}] قهوة الصباح / ചായ കുടിച്ചു ☕🙂")
add("E note", "Note mentions IMPS transfer, category Rent", "READY. a normal expense (transfers are detected from the category only)", cat="Rent", note="[{R}] Paid via IMPS transfer to landlord")
add("E note", "Note made only of spaces", "READY. note empty after trimming", level="OBSERVE", note="   ", amt="{n}.00")
add("E note", "Note that looks like HTML", "READY. shown as plain text, nothing executes", note="[{R}] <script>alert(1)</script> <b>bold</b>")
# ---------- F. structure (raw lines) ----------
add("F structure", "Row with only 5 cells (no note, no source)", "READY (lenient) or a clear 'too few columns' error", level="OBSERVE",
    raw="2026-11-09,10:00,expense,Food & Dining,{n}.00")
add("F structure", "Row with extra cells (unquoted comma in the note)", "Ideal: warning 'too many columns'. Must not silently lose text", level="OBSERVE",
    raw="2026-11-10,12:00,expense,Food & Dining,{n}.00,[{R}] Bought pens, notebooks, files,com.test.app,EXTRA")
add("F structure", "Completely blank line follows", "Skipped silently (not an error, not counted as a transaction)", raw="2026-11-11,12:30,expense,Food & Dining,{n}.00,[{R}] row before a blank line,com.test.app\r\n")
add("F structure", "Line made only of commas follows", "Skipped as blank", level="OBSERVE", raw="2026-11-12,13:00,expense,Food & Dining,{n}.00,[{R}] row before a commas-only line,com.test.app\r\n,,,,,,")
add("F structure", "Header row repeated in the middle (merged exports)", "Ideal: the repeated header is skipped with a note", level="OBSERVE", raw="Date,Time,Type,Category,Amount,Note,Source\r\n2026-11-13,14:00,expense,Food & Dining,{n}.00,[{R}] first row after a repeated header,com.test.app")
add("F structure", "First of two identical rows", "READY. identical rows inside one file are NOT duplicates of each other", raw="2026-11-14,15:00,expense,Coffee,{n}.00,[{R}] identical pair,com.test.app")
add("F structure", "Second of two identical rows (exact copy of the previous row)", "READY. both rows import (identical rows inside one file are not duplicates of each other)", dup_prev=True)
add("F structure", "Row with a different note but same date, amount and category", "READY. not a duplicate (the note differs)", raw="2026-11-14,15:00,expense,Coffee,{n}.00,[{R}] same time and amount as the pair but another note,com.test.app")
add("F structure", "TOTAL summary row at the very end", "SKIPPED as a summary row, never imported", count=False, raw="Total,,,,99999.00,,")

counted = [c for c in cases if c["counted"]]
LAST = counted[-1]["n"]

def write(name, text, encoding="utf-8", newline="\r\n", bom=False):
    data = text.replace("\n", newline) if newline != "\n" else text
    path = os.path.join(OUT, name)
    with open(path, "wb") as fh:
        fh.write(data.encode(encoding))
    return path

body = "\r\n".join([",".join(HDR)] + [c["line"] for c in cases]) + "\r\n"
with open(os.path.join(OUT, "01_main_edge_cases_buddy_format.csv"), "wb") as fh:
    fh.write((BOM + body).encode("utf-8"))

# ---------- extra files ----------
def raw_write(name, data: bytes):
    with open(os.path.join(OUT, name), "wb") as fh:
        fh.write(data)

# 02 generic statement with preamble, balance column, two wallets/currencies, total rows
g = """Account Statement
Account: XXXX0000
Period: 01/11/2026 - 24/11/2026

Date,Description,Amount,Balance,Wallet,Currency
03/11/2026,Coffee shop,-4.50,995.50,Cash,USD
04/11/2026,Salary November,"2,500.00","3,495.50",Bank,USD
05/11/2026,Groceries,"(75.00)","3,420.50",Bank,USD
12/11/2026,Taxi ride,-$12.99,"3,407.51",Cash,USD
13/11/2026,Freelance payment,"1,250.00","4,657.51",Bank,USD
15/11/2026,Hotel Berlin,-89.00,"4,568.51",Travel card,EUR
18/11/2026,Refund online order,20.00,"4,588.51",Bank,USD
20/11/2026,Gym,-$ 30,"4,558.51",Cash,USD
,,,,,
Total,,"3,540.00",,,
Closing Balance,,,"4,558.51",,
"""
raw_write("02_generic_statement_preamble_balance_wallets.csv", g.replace("\n", "\r\n").encode("utf-8"))

# 03 separate income / expense columns
i3 = """Date,Note,Income,Expense,Category,Balance
2026-11-02,Salary,"3,000.00",,Salary,3000.00
2026-11-03,Rent paid,,"1,200.00",Rent,1800.00
2026-11-04,Both columns filled,50,20,Misc,1830.00
2026-11-05,Both columns empty,,,Misc,1830.00
2026-11-06,Negative expense,,-30,Food & Dining,1800.00
2026-11-07,Income zero and expense 15,0,15,Coffee,1785.00
2026-11-08,Text in the income column,abc,,Misc,1785.00
2026-11-09,Cashback,5.00,,Cashback,1790.00
"""
raw_write("03_separate_income_expense_columns.csv", i3.replace("\n", "\r\n").encode("utf-8"))

# 04 Arabic headers, Arabic-Indic digits (UTF-8 with BOM)
a4 = [
 "التاريخ,الوقت,النوع,الفئة,المبلغ,ملاحظة",
 "٢٠٢٦-١١-٠٥,٠٩:١٥,مصروف,طعام,٤٥٫٥٠,غداء مع الأصدقاء",
 "٢٠٢٦-١١-٠٦,١٠:٠٠,دخل,راتب,\"٣٬٠٠٠٫٠٠\",راتب نوفمبر",
 "٢٠٢٦-١١-٠٧,١١:٣٠,مصروف,وقود,\u200f١٢٠,تعبئة بنزين",
 "٢٠٢٦/١١/٠٨,١٢:٠٠,مصروف,إيجار,٨٠٠,إيجار الشقة",
 "٢٠٢٦-١١-٠٩,١٣:٠٠,مصروف,فئة جديدة,٣٥,ملاحظة بدون تصنيف معروف",
]
raw_write("04a_arabic_headers_digits_utf8_bom.csv", (BOM + "\r\n".join(a4) + "\r\n").encode("utf-8"))

# 04b Windows-1256 (no Arabic-Indic digits exist in that code page)
b4 = [
 "التاريخ,الوقت,النوع,الفئة,المبلغ,ملاحظة",
 "2026-11-05,09:15,مصروف,طعام,45.50,غداء مع الأصدقاء",
 "2026-11-06,10:00,دخل,راتب,3000.00,راتب نوفمبر",
 "2026-11-07,11:30,مصروف,وقود,120.00,تعبئة بنزين",
]
raw_write("04b_arabic_windows1256.csv", ("\r\n".join(b4) + "\r\n").encode("cp1256"))
# 04c UTF-16 LE with BOM
raw_write("04c_arabic_utf16le_bom.csv", ("\r\n".join(b4) + "\r\n").encode("utf-16"))

# 05 semicolon delimited, comma decimals, dd.MM.yyyy
s5 = """Date;Time;Type;Category;Amount;Note
15.11.2026;09:00;expense;Groceries;"1.234,56";Supermarkt
16.11.2026;10:30;expense;Coffee;"3,80";Kaffee
17.11.2026;11:00;income;Salary;"2.500,00";Gehalt
18.11.2026;12:15;expense;Fuel;"45,5";Tanken
"""
raw_write("05_semicolon_decimal_comma.csv", s5.replace("\n", "\r\n").encode("utf-8"))

# 06 unrecognised headers (German), comma delimited
g6 = """Datum,Beschreibung,Betrag,Kategorie
2026-11-02,Supermarkt,-45.20,Lebensmittel
2026-11-03,Gehalt,2500.00,Einkommen
2026-11-04,Tankstelle,-60.00,Auto
"""
raw_write("06_unknown_headers_german.csv", g6.replace("\n", "\r\n").encode("utf-8"))

# 07 no header row
n7 = """2026-11-02,Supermarket,-45.20
2026-11-03,Salary,2500.00
2026-11-04,Fuel station,-60.00
"""
raw_write("07_no_header_row.csv", n7.replace("\n", "\r\n").encode("utf-8"))

# 08 balance column only
b8 = """Date,Description,Balance
2026-11-02,Supermarket,954.80
2026-11-03,Salary,3454.80
"""
raw_write("08_balance_column_only.csv", b8.replace("\n", "\r\n").encode("utf-8"))

# 09 empty and header only
raw_write("09a_empty_file.csv", b"")
raw_write("09b_header_only.csv", (",".join(HDR) + "\r\n").encode("utf-8"))

# 10 fake Excel (zip container with .xlsx extension)
with zipfile.ZipFile(os.path.join(OUT, "10_fake_excel.xlsx"), "w") as z:
    z.writestr("[Content_Types].xml", "<Types/>")
    z.writestr("xl/workbook.xml", "<workbook/>")

# 11 over the 2,000 row limit
r = [",".join(HDR)]
base = datetime.date(2025, 1, 1)
for k in range(1, 2002):
    day = base + datetime.timedelta(days=k % 700)
    r.append(f"{day.isoformat()},{8 + k % 12:02d}:{k % 60:02d},expense,Food & Dining,{k}.25,[G{k:04d}] bulk row,")
raw_write("11_over_limit_2001_rows.csv", ("\r\n".join(r) + "\r\n").encode("utf-8"))

# 12 tab delimited
t12 = "Date\tTime\tType\tCategory\tAmount\tNote\n2026-11-02\t09:00\texpense\tFood & Dining\t15.00\ttab file row one\n2026-11-03\t10:00\tincome\tSalary\t100.00\ttab file row two\n"
raw_write("12_tab_delimited.csv", t12.replace("\n", "\r\n").encode("utf-8"))

# 13 unclosed quote swallows the rest of the file
u13 = """Date,Time,Type,Category,Amount,Note,Source
2026-11-01,09:00,expense,Food & Dining,10.00,"Unclosed quote starts here,
2026-11-02,09:00,expense,Food & Dining,20.00,this row is swallowed
2026-11-03,09:00,expense,Food & Dining,30.00,and this one
2026-11-04,09:00,income,Salary,40.00,and this one too
"""
raw_write("13_unclosed_quote.csv", u13.replace("\n", "\r\n").encode("utf-8"))

# 14 stray quote characters inside unquoted fields
q14 = """Date,Time,Type,Category,Amount,Note,Source
2026-11-01,09:00,expense,Other,11.00,Bought 5" pipe,
2026-11-02,09:00,expense,Other,12.00,He said "hello" loudly,
2026-11-03,09:00,expense,Other,13.00,"Properly ""quoted"" text",
"""
raw_write("14_stray_quotes.csv", q14.replace("\n", "\r\n").encode("utf-8"))

# ---------- README ----------
def fmt(c):
    return "\n".join([
        "| Row | Group | What the row tests | Expected result | Level |",
        "|---|---|---|---|---|"] + [
        "| %s | %s | %s | %s | %s |" % (
            ("R%02d again" % c_["n"]) if c_.get("again") else (("R%02d" % c_["n"]) if c_["n"] else "last line"),
            c_["group"], c_["what"].replace("|", "/"), c_["expect"].replace("|", "/"), c_["level"])
        for c_ in cases])

readme = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "README_template.md"), encoding="utf-8").read()
readme = readme.replace("{{MAIN_TABLE}}", fmt(cases)).replace("{{LAST}}", str(LAST))
with open(os.path.join(OUT, "README_expected_results.md"), "w", encoding="utf-8") as fh:
    fh.write(readme)
print("rows with ids:", LAST, "cases listed:", len(cases))
