// Builds lib/l10n/app_<locale>.arb from lib/l10n/parts/*.json, then the app
// regenerates AppLocalizations (flutter gen-l10n, also run by pub get).
//
// A part file holds one area of the app, with every language side by side:
//
//   {
//     "todayTitle": {"en": "Today", "fr": "Aujourd'hui", ...},
//     "periodInDays": {
//       "en": "Period may start in {days} days", "fr": "...", ...,
//       "@": {"placeholders": {"days": {"type": "int"}}}
//     }
//   }
//
// Keys must be unique across all parts (prefix them with the area).
// Run: dart run tool/build_l10n.dart
import 'dart:convert';
import 'dart:io';

const locales = ['en', 'fr', 'es', 'de', 'it', 'nb', 'ar'];

void main() {
  final parts = Directory('lib/l10n/parts')
      .listSync()
      .whereType<File>()
      .where((f) => f.path.endsWith('.json'))
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path));
  final arbs = {
    for (final l in locales) l: <String, Object?>{'@@locale': l},
  };
  final seen = <String, String>{};
  final missing = <String>[];
  for (final file in parts) {
    final name = file.uri.pathSegments.last;
    final Map<String, dynamic> json;
    try {
      json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
    } on FormatException catch (e) {
      stderr.writeln('Invalid JSON in $name: ${e.message}');
      exitCode = 1;
      return;
    }
    for (final entry in json.entries) {
      final key = entry.key;
      if (seen.containsKey(key)) {
        stderr.writeln('Duplicate key "$key" in $name and ${seen[key]}');
        exitCode = 1;
        return;
      }
      seen[key] = name;
      final values = entry.value as Map<String, dynamic>;
      final meta = values['@'];
      for (final l in locales) {
        final v = values[l] ?? values['en'];
        if (values[l] == null) missing.add('$name:$key:$l');
        arbs[l]![key] = v;
      }
      if (meta != null) arbs['en']!['@$key'] = meta;
    }
  }
  const encoder = JsonEncoder.withIndent('  ');
  for (final l in locales) {
    File('lib/l10n/app_$l.arb').writeAsStringSync(
      '${encoder.convert(arbs[l])}\n',
    );
  }
  stdout.writeln(
    'Built ${locales.length} ARB files, ${seen.length} keys from '
    '${parts.length} parts.',
  );
  if (missing.isNotEmpty) {
    stdout.writeln(
      '${missing.length} missing translations fell back to English, e.g. '
      '${missing.take(5).join(', ')}',
    );
  }
}
