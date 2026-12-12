// Starter tool: make the template your own project, and create the platform folders with flavours.
//
//   dart run tool/starter.dart clean --name my_app [--app-name "My App"] [--remove-example] [--dry-run]
//   dart run tool/starter.dart platforms --org com.mycompany
//
// Uses dart:io only. Run it from the project root.
import 'dart:convert';
import 'dart:io';

const _starterPackage = 'ccz_flutter_starter';
const _exampleStart = '// starter:example-start';
const _exampleEnd = '// starter:example-end';

/// Files and folders of the example feature (removed by `clean --remove-example`).
const _examplePaths = [
  'lib/ui/checklist',
  'lib/data/repositories/checklist',
  'lib/domain/models/checklist_item.dart',
  'test/ui/checklist',
  'test/data/repositories/checklist',
  'test/goldens/home_golden_test.dart',
  'testing/fakes/fake_checklist_repository.dart',
];

/// Starter-only files that a new project does not need.
const _starterOnlyPaths = ['docs/testers.md'];

const _flavors = {'dev': 'DEV', 'uat': 'UAT', 'prod': ''};

Future<void> main(List<String> args) async {
  if (!File('pubspec.yaml').existsSync()) {
    _fail('Run this from the project root (the folder with pubspec.yaml).');
  }
  if (args.isEmpty) _usage();
  final options = _parse(args.skip(1).toList());
  switch (args.first) {
    case 'clean':
      await _clean(options);
    case 'platforms':
      await _platforms(options);
    default:
      _usage();
  }
}

// ---------------------------------------------------------------------------------------------
// clean

Future<void> _clean(Map<String, String> options) async {
  final current = _packageName();
  // A second run (e.g. only to add --remove-example later) never touches the project's own name,
  // README, CHANGELOG or brand: those steps run only while the project is still the starter.
  final isStarter = current == _starterPackage;
  final name = options['name'] ?? (isStarter ? null : current);
  if (name == null || !RegExp(r'^[a-z][a-z0-9_]*$').hasMatch(name)) {
    _fail('--name is required: lower_case_with_underscores, e.g. --name my_app');
  }
  final appName = options['app-name'] ?? _titleCase(name);
  final removeExample = options.containsKey('remove-example');
  final dryRun = options.containsKey('dry-run');

  stdout.writeln(
    isStarter
        ? 'Cleaning the starter: package $current → $name, app name "$appName"'
        : 'Already cleaned ($current): only the steps you asked for run',
  );
  if (dryRun) stdout.writeln('Dry run: nothing is written.');

  // 1. Package name in pubspec.yaml and every import.
  var pubspec = _read('pubspec.yaml');
  if (name != current) {
    pubspec = pubspec.replaceFirst(RegExp(r'^name: .*$', multiLine: true), 'name: $name');
    for (final file in _dartFiles()) {
      final source = _read(file.path);
      final renamed = source.replaceAll('package:$current/', 'package:$name/');
      if (renamed != source) _write(file.path, renamed, dryRun);
    }
  }

  if (isStarter) {
    // 2. Branding: no starter logo or tagline.
    pubspec = pubspec.replaceFirst(
      RegExp(r'^description: .*$', multiLine: true),
      'description: ${jsonEncode('$appName.')}',
    );
    _write('lib/config/brand.dart', _brandFile(appName), dryRun);
    _delete('assets/brand', dryRun);
    pubspec = pubspec.replaceFirst('  assets:\n    - assets/brand/\n', '');

    // 3. Golden images show the old brand: make new ones with the "Update goldens" workflow.
    final goldens = Directory('test/goldens');
    if (goldens.existsSync()) {
      for (final png in goldens.listSync().whereType<File>().where((f) => f.path.endsWith('.png'))) {
        _delete(png.path, dryRun);
      }
    }
  }
  _write('pubspec.yaml', pubspec, dryRun);

  // 4. The example feature, if asked.
  if (removeExample) {
    for (final path in _examplePaths) {
      _delete(path, dryRun);
    }
    for (final file in _dartFiles()) {
      if (!file.existsSync()) continue;
      final source = _read(file.path);
      final stripped = _stripExample(source);
      if (stripped != source) _write(file.path, stripped, dryRun);
    }
  }

  // 5. Project docs instead of starter docs.
  if (isStarter) {
    for (final path in _starterOnlyPaths) {
      _delete(path, dryRun);
    }
    _write('README.md', _projectReadme(name, appName), dryRun);
    _write('CHANGELOG.md', _projectChangelog(), dryRun);
  }

  if (!dryRun) await _run('dart', ['format', '.']);

  stdout.writeln('''

Done. Next:
  1. flutter pub get
  2. dart run tool/starter.dart platforms --org com.yourcompany
  3. Pick your palette in lib/ui/core/themes/palettes/ and run flutter test (the contrast test checks it).
  4. LICENSE was kept: the starter's MIT notice must stay with its code. Add your own licence for your code.
''');
}

/// Removes every block between the example markers, markers included.
String _stripExample(String source) {
  final out = <String>[];
  var skipping = false;
  for (final line in source.split('\n')) {
    final trimmed = line.trim();
    if (trimmed == _exampleStart) {
      skipping = true;
      continue;
    }
    if (trimmed == _exampleEnd) {
      skipping = false;
      continue;
    }
    if (!skipping) out.add(line);
  }
  return out.join('\n');
}

// ---------------------------------------------------------------------------------------------
// platforms

Future<void> _platforms(Map<String, String> options) async {
  final org = options['org'];
  if (org == null || !RegExp(r'^[a-zA-Z][a-zA-Z0-9_]*(\.[a-zA-Z][a-zA-Z0-9_]*)+$').hasMatch(org)) {
    _fail('--org is required, reverse domain style, e.g. --org com.mycompany');
  }
  final name = _packageName();
  final rawName = RegExp(r"appName = '((?:[^'\\]|\\.)*)'").firstMatch(_read('lib/config/brand.dart'))?.group(1);
  final appName = rawName == null ? name : _dartUnescape(rawName);

  // 1. flutter create fills in what is missing and keeps existing files.
  final hadWidgetTest = File('test/widget_test.dart').existsSync();
  await _run('flutter', ['create', '--org', org, '--project-name', name, '--platforms', 'ios,android', '.']);
  if (!hadWidgetTest && File('test/widget_test.dart').existsSync()) {
    // The default counter-app test does not match this app.
    File('test/widget_test.dart').deleteSync();
  }

  // 2. Android flavours.
  _patchAndroidGradle();
  for (final MapEntry(key: flavor, value: suffix) in _flavors.entries) {
    final label = suffix.isEmpty ? appName : '$appName $suffix';
    _write('android/app/src/$flavor/res/values/strings.xml', _stringsXml(label), false);
  }
  _patchAndroidManifest();

  stdout.writeln('''

Android: flavours dev, uat and prod are set up (app ids .dev and .uat install next to prod).
  flutter run --flavor dev -t lib/main_dev.dart

iOS: flavours need shared Xcode schemes. Follow docs/ios-flavours.md (about 10 minutes in Xcode).
Until then, run iOS without --flavor:
  flutter run -t lib/main_dev.dart
''');
}

void _patchAndroidGradle() {
  const path = 'android/app/build.gradle.kts';
  final file = File(path);
  if (!file.existsSync()) {
    stdout.writeln('! $path not found: add the flavours by hand (docs.flutter.dev/deployment/flavors).');
    return;
  }
  var gradle = _read(path);
  if (gradle.contains('productFlavors')) {
    stdout.writeln('  $path already has productFlavors, left as is.');
    return;
  }
  final buildTypes = RegExp(r'^\s*buildTypes\s*\{', multiLine: true).firstMatch(gradle);
  if (buildTypes == null) {
    stdout.writeln('! Could not find buildTypes in $path. Add this block inside android { }:\n$_gradleFlavors');
    return;
  }
  gradle = gradle.replaceRange(buildTypes.start, buildTypes.start, '\n$_gradleFlavors');
  // flutter_secure_storage needs Android 6.0 (API 23) or later.
  gradle = gradle.replaceFirst('minSdk = flutter.minSdkVersion', 'minSdk = maxOf(flutter.minSdkVersion, 23)');
  _write(path, gradle, false);
  stdout.writeln('  $path: flavours added.');
}

void _patchAndroidManifest() {
  const path = 'android/app/src/main/AndroidManifest.xml';
  if (!File(path).existsSync()) return;
  var manifest = _read(path);
  manifest = manifest.replaceFirst(RegExp(r'android:label="[^"]*"'), 'android:label="@string/app_name"');
  if (!manifest.contains('android:allowBackup')) {
    // Tokens in secure storage can't be restored on another device ("Failed to unwrap key"):
    // flutter_secure_storage advises turning Auto Backup off.
    manifest = manifest.replaceFirst('<application', '<application\n        android:allowBackup="false"');
  }
  _write(path, manifest, false);
  stdout.writeln('  $path: app name per flavour, Auto Backup off.');
}

const _gradleFlavors = '''
    // Flavours of the strategy: dev (SIT), uat (UAT), prod (store). Names come from
    // src/<flavour>/res/values/strings.xml.
    flavorDimensions += "env"
    productFlavors {
        create("dev") {
            dimension = "env"
            applicationIdSuffix = ".dev"
        }
        create("uat") {
            dimension = "env"
            applicationIdSuffix = ".uat"
        }
        create("prod") {
            dimension = "env"
        }
    }
''';

String _stringsXml(String label) => '''
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <string name="app_name">${_xmlEscape(label)}</string>
</resources>
''';

// ---------------------------------------------------------------------------------------------
// Files written by clean

String _brandFile(String appName) => '''
/// Branding for $appName.
abstract final class Brand {
  static const String appName = '${_dartEscape(appName)}';

  /// Logo for light backgrounds, or null for none. Add the file under assets/ and list it in pubspec.yaml.
  static const String? logoLight = null;

  /// Logo for dark backgrounds, or null for none.
  static const String? logoDark = null;

  /// Shown under the title on the home screen, or null for none.
  static const String? tagline = null;
}
''';

String _projectReadme(String name, String appName) => '''
# $appName

Flutter app for iOS and Android. Started from the Cyber Crewz Flutter starter, which follows the
Strategy Hub Flutter strategy: https://learn.cybercrewz.com/mobile/flutter

## Run

```bash
flutter pub get
flutter run --flavor dev -t lib/main_dev.dart
```

## Before every push

```bash
dart format .
flutter analyze
flutter test --exclude-tags golden
```

## Flavours

| Flavour | Built from | Backend | Entry point |
| --- | --- | --- | --- |
| dev | `dev` | SIT | `lib/main_dev.dart` |
| uat | `release/*` | UAT | `lib/main_uat.dart` |
| prod | the release tag | production | `lib/main_prod.dart` |

More: `docs/theme.md` (theme layers and tokens), `docs/ios-flavours.md` (Xcode schemes).
''';

String _projectChangelog() => '''
# Changelog

## 0.1.0 (unreleased)

- Project created from the Cyber Crewz Flutter starter.
''';

// ---------------------------------------------------------------------------------------------
// Helpers

String _packageName() {
  final match = RegExp(r'^name:\s*(\S+)', multiLine: true).firstMatch(_read('pubspec.yaml'));
  if (match == null) _fail('No name: in pubspec.yaml');
  return match.group(1)!;
}

Iterable<File> _dartFiles() sync* {
  for (final folder in ['lib', 'test', 'testing', 'integration_test']) {
    final dir = Directory(folder);
    if (!dir.existsSync()) continue;
    yield* dir.listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.dart'));
  }
}

/// Reads a text file with Unix line endings.
String _read(String path) => File(path).readAsStringSync().replaceAll('\r\n', '\n');

void _write(String path, String content, bool dryRun) {
  if (dryRun) {
    stdout.writeln('  would write $path');
    return;
  }
  final file = File(path);
  file.parent.createSync(recursive: true);
  file.writeAsStringSync(content);
}

void _delete(String path, bool dryRun) {
  final type = FileSystemEntity.typeSync(path);
  if (type == FileSystemEntityType.notFound) return;
  if (dryRun) {
    stdout.writeln('  would delete $path');
    return;
  }
  if (type == FileSystemEntityType.directory) {
    Directory(path).deleteSync(recursive: true);
  } else {
    File(path).deleteSync();
  }
  stdout.writeln('  deleted $path');
}

Future<void> _run(String executable, List<String> arguments) async {
  stdout.writeln('\$ $executable ${arguments.join(' ')}');
  final process = await Process.start(executable, arguments, runInShell: true, mode: ProcessStartMode.inheritStdio);
  final code = await process.exitCode;
  if (code != 0) _fail('$executable exited with code $code');
}

Map<String, String> _parse(List<String> args) {
  final options = <String, String>{};
  for (var i = 0; i < args.length; i++) {
    final arg = args[i];
    if (!arg.startsWith('--')) _fail('Unexpected argument: $arg');
    final body = arg.substring(2);
    final eq = body.indexOf('=');
    if (eq >= 0) {
      options[body.substring(0, eq)] = body.substring(eq + 1);
    } else if (i + 1 < args.length && !args[i + 1].startsWith('--')) {
      options[body] = args[++i];
    } else {
      options[body] = '';
    }
  }
  return options;
}

String _titleCase(String name) =>
    name.split('_').where((w) => w.isNotEmpty).map((w) => '${w[0].toUpperCase()}${w.substring(1)}').join(' ');

/// Text for an Android string resource: XML entities, escaped quotes, and no leading @ or ?.
String _xmlEscape(String s) {
  final escaped = s
      .replaceAll(r'\', r'\\')
      .replaceAll('&', '&amp;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;')
      .replaceAll("'", r"\'")
      .replaceAll('"', r'\"');
  return escaped.startsWith('@') || escaped.startsWith('?') ? '\\$escaped' : escaped;
}

/// Text inside a single-quoted Dart string.
String _dartEscape(String s) => s.replaceAll(r'\', r'\\').replaceAll("'", r"\'").replaceAll(r'$', r'\$');

/// The reverse of [_dartEscape].
String _dartUnescape(String s) => s.replaceAllMapped(RegExp(r'\\(.)'), (m) => m.group(1)!);

Never _usage() {
  stdout.writeln('''
Usage:
  dart run tool/starter.dart clean --name my_app [--app-name "My App"] [--remove-example] [--dry-run]
      Renames the package, removes the starter branding, logo and golden images, writes a project
      README and CHANGELOG. --remove-example also removes the example checklist feature.
  dart run tool/starter.dart platforms --org com.mycompany
      Creates the android/ and ios/ folders and sets up the dev, uat and prod flavours on Android.
''');
  exit(64);
}

Never _fail(String message) {
  stderr.writeln('starter: $message');
  exit(1);
}
