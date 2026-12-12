import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Rules of the strategy that a scan can check.
void main() {
  List<File> dartFiles(String folder) => Directory(folder)
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('.dart'))
      .toList();

  String unix(String path) => path.replaceAll(r'\', '/');

  test('widgets read theme roles: no colour values or palettes outside ui/core/themes', () {
    final offenders = [
      for (final file in dartFiles('lib/ui'))
        if (!unix(file.path).contains('lib/ui/core/themes/'))
          if (RegExp(r'Color\(0x|themes/palettes/|\bColors\.').hasMatch(file.readAsStringSync())) unix(file.path),
    ];
    expect(offenders, isEmpty, reason: 'Use context.colors.<role> instead: $offenders');
  });

  test('only the API client imports the HTTP package', () {
    final offenders = [
      for (final file in dartFiles('lib'))
        if (!unix(file.path).endsWith('lib/data/services/api_client.dart'))
          if (file.readAsStringSync().contains("package:http/")) unix(file.path),
    ];
    expect(offenders, isEmpty, reason: 'Talk HTTP through ApiClient: $offenders');
  });

  test('a feature never imports another feature', () {
    final offenders = <String>[];
    for (final feature in Directory('lib/ui').listSync().whereType<Directory>()) {
      final name = unix(feature.path).split('/').last;
      // `core` is shared by everyone; `home` is where features are put together (home_sections.dart).
      if (name == 'core' || name == 'home') continue;
      for (final file in dartFiles(feature.path)) {
        final imports = RegExp(r"import 'package:[^/]+/ui/([^/]+)/").allMatches(file.readAsStringSync());
        for (final match in imports) {
          final target = match.group(1);
          if (target != name && target != 'core') offenders.add('${unix(file.path)} → $target');
        }
      }
    }
    expect(offenders, isEmpty, reason: 'Move shared code to ui/core or data/: $offenders');
  });
}
