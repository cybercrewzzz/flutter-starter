<p align="center">
  <img src="assets/brand/logo_light.png" width="96" alt="Cyber Crewz logo">
</p>

# Cyber Crewz Flutter starter

A Flutter starting point for iOS and Android, built and maintained by the Cyber Crewz team. It is the working
version of the **Flutter app engineering strategy** on the Cyber Crewz Strategy Hub
(<https://learn.cybercrewz.com/mobile/flutter>): every folder and rule below comes from that page.

> **Status: 0.1.0, not yet verified.** The code was written without a local Flutter install. Its first real
> check is the CI run (or a tester following [docs/testers.md](docs/testers.md)). Until that passes, expect small
> fixes. Last checked against Flutter 3.50 docs: 13 December 2026.

## What you get

- **Flutter's own architecture:** views and view models per feature in `lib/ui/`, repositories and services in
  `lib/data/`, `Result` and `Command` in `lib/utils/`. Dependency injection with `provider`, routes with `go_router`.
- **A three-layer theme:** palettes → semantic roles in a `ThemeExtension` (light and dark) → widgets. A unit test
  checks the WCAG contrast of every colour pair; another fails if a widget uses a raw colour.
- **Three flavours:** `dev`, `uat` and `prod`, installed side by side, each with its own entry point and a corner
  banner on test builds.
- **Typed errors:** one API client, a sealed `AppError`, retries only for reads, HTTPS enforced outside `dev`.
- **Storage done right:** settings in `shared_preferences`, tokens in `flutter_secure_storage`, no secrets in the app.
- **Tests:** unit tests with fakes, widget tests for every state, Flutter's accessibility guideline checks, golden
  images in light and dark, and one integration test.
- **CI:** format, analyze, tests, Android and iOS builds on every pull request (GitHub Actions); Dependabot; a pull
  request template.
- **An example feature** (a getting-started checklist) that shows the whole path from repository to screen, and a
  one-command way to remove it.

## Quick start

You need Flutter 3.50 (stable). The version is pinned in `pubspec.yaml`.

```bash
flutter pub get
dart run tool/starter.dart platforms --org com.yourcompany
flutter run --flavor dev -t lib/main_dev.dart
```

`platforms` runs `flutter create` for Android and iOS (keeping the existing files) and sets up the Android flavours.
iOS flavours need Xcode schemes: see [docs/ios-flavours.md](docs/ios-flavours.md). Until then, run iOS with
`flutter run -t lib/main_dev.dart`.

## Make it yours

```bash
dart run tool/starter.dart clean --name my_app --app-name "My App"
```

This renames the package and every import, removes the Cyber Crewz logo, tagline and golden images, and writes a
README and CHANGELOG for your project. Add `--remove-example` to delete the example checklist feature as well, and
`--dry-run` to see what would change first. Then pick your colours in `lib/ui/core/themes/palettes/` and run
`flutter test`: the contrast test tells you if a pair fails.

## Everyday commands

```bash
dart format .                                   # before every push
flutter analyze
flutter test --exclude-tags golden              # unit, widget, accessibility, contrast
flutter test integration_test --flavor dev      # on a device or emulator
flutter run --flavor uat -t lib/main_uat.dart
```

Release builds (CI):

```bash
flutter build appbundle --flavor prod -t lib/main_prod.dart \
  --build-name 1.4.0 --build-number 512 --obfuscate --split-debug-info=build/symbols
```

## Folder structure

```
lib/
  main_dev.dart  main_uat.dart  main_prod.dart   one entry point per flavour
  app/                bootstrap (error hooks, providers), root widget, crash reporter interface
  config/             AppConfig per flavour (never secrets), Brand
  routing/            go_router routes
  domain/models/      immutable models
  data/services/      ApiClient, KeyValueService, TokenStore (no state)
  data/repositories/  abstract repository + implementations
  ui/core/themes/     palettes → AppColors → AppTheme, spacing and radius tokens
  ui/core/ui/         shared widgets: logo, flavour banner, loading / error / empty views
  ui/<feature>/       view_models/ and widgets/
  utils/              Result, Command, AppError
test/                 mirrors lib/
testing/              fakes and TestApp, shared by all tests
integration_test/     the critical journey
tool/starter.dart     clean and platforms commands
```

## Golden images

Golden tests compare screenshots of the home screen in light and dark. They render differently on each operating
system, so they are made and compared on Linux only: run the **Update goldens** workflow in GitHub Actions, check the
images in its artifact, and commit them to `test/goldens/`. Until a font is bundled, text in goldens shows as boxes
(see [docs/theme.md](docs/theme.md)).

## Not included (on purpose)

- **A crash-reporting service:** `lib/app/crash_reporter.dart` is the interface; plug in the service you choose.
- **Code generation:** the example model is written by hand. Add `freezed` when your models grow.
- **A bundled font, a minimum-supported-version check, signing setup:** project decisions; the strategy explains
  each one.

## Licence

MIT, see [LICENSE](LICENSE). Keep the notice when you reuse this code.
