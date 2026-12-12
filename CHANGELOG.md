# Changelog

All notable changes to this starter. Versions follow Semantic Versioning.

## 0.1.0 (13 December 2026, not yet verified)

First version, following the Strategy Hub Flutter strategy (13 December 2026):

- Architecture from the Flutter docs: MVVM per feature, repositories and services, `Result`, `Command`, `provider`
  and `go_router`.
- Three-layer theme (palettes → `AppColors` `ThemeExtension` → widgets) in light and dark, with a WCAG contrast test
  and a test that keeps raw colours out of widgets.
- Flavours `dev`, `uat` and `prod` with separate entry points and a flavour banner; Android flavours set up by
  `tool/starter.dart platforms`, iOS steps in `docs/ios-flavours.md`.
- One API client with a sealed `AppError`, HTTPS enforced outside `dev`, retries for reads only.
- Settings in `shared_preferences`, tokens in `flutter_secure_storage`.
- Unit, widget, accessibility, golden and integration tests with fakes.
- CI on GitHub Actions (format, analyze, tests, Android and iOS builds), an "Update goldens" workflow, Dependabot.
- `tool/starter.dart clean` to rename the project and remove the starter branding and the example feature.
- Written without a local Flutter install: the first CI run and tester run are its first real check.
