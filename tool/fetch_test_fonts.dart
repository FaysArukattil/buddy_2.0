// tool/fetch_test_fonts.dart
//
// Downloads OFL-licensed Noto Sans test fonts for widget stress tests.
// Note: As specified, do NOT run this tool automatically; ask the user before downloading.
// These fonts are cached in test/fonts_cache/ (git-ignored) and never bundled into the app.

import 'dart:io';

const Map<String, String> kTestFonts = {
  'NotoSansTamil-Regular.ttf':
      'https://raw.githubusercontent.com/google/fonts/main/ofl/notosanstamil/NotoSansTamil%5Bwdth%2Cwght%5D.ttf',
  'NotoSansTelugu-Regular.ttf':
      'https://raw.githubusercontent.com/google/fonts/main/ofl/notosanstelugu/NotoSansTelugu%5Bwdth%2Cwght%5D.ttf',
  'NotoSansBengali-Regular.ttf':
      'https://raw.githubusercontent.com/google/fonts/main/ofl/notosansbengali/NotoSansBengali%5Bwdth%2Cwght%5D.ttf',
  'NotoSansSC-Regular.ttf':
      'https://raw.githubusercontent.com/google/fonts/main/ofl/notosanssc/NotoSansSC%5Bwght%5D.ttf',
};

Future<void> main() async {
  final outDir = Directory('test/fonts_cache');
  if (!outDir.existsSync()) {
    outDir.createSync(recursive: true);
  }

  stdout.writeln('=== Fetching Test Fonts (OFL License) into test/fonts_cache/ ===');

  final client = HttpClient();
  try {
    for (final entry in kTestFonts.entries) {
      final fileName = entry.key;
      final url = entry.value;
      final targetFile = File('${outDir.path}/$fileName');

      if (targetFile.existsSync() && targetFile.lengthSync() > 1000) {
        stdout.writeln('Already cached: $fileName (${targetFile.lengthSync()} bytes)');
        continue;
      }

      stdout.writeln('Downloading $fileName from $url...');
      final request = await client.getUrl(Uri.parse(url));
      final response = await request.close();

      if (response.statusCode == 200) {
        final bytes = await response.fold<List<int>>([], (p, e) => p..addAll(e));
        await targetFile.writeAsBytes(bytes);
        stdout.writeln('Downloaded: $fileName (${bytes.length} bytes)');
      } else {
        stderr.writeln('Failed to download $fileName: HTTP ${response.statusCode}');
      }
    }
  } finally {
    client.close();
  }

  stdout.writeln('Finished fetching test fonts.');
}
