# Testing the starter (for testers)

The starter was written without a local Flutter install, so it needs a first real run. Please follow these steps
and send a screenshot (or the copied text) after each step marked 📸. If a step fails, stop there and send the
error: that's the most useful result.

**You need:** Flutter 3.50 stable (`flutter --version`), Android Studio with an emulator or an Android phone, and for
iOS a Mac with Xcode 26.

## 1. Get the code ready

```bash
flutter --version          # 📸 the version lines
flutter pub get            # 📸 the end of the output
dart format .
git status                 # 📸 which files the formatter changed (if any)
```

## 2. Checks

```bash
flutter analyze            # 📸 "No issues found!" or the list of issues
flutter test --exclude-tags golden   # 📸 the last lines ("All tests passed!" or the failures)
```

## 3. Platform folders and flavours

```bash
dart run tool/starter.dart platforms --org com.example.starter   # 📸 the output
```

## 4. Run on Android

```bash
flutter run --flavor dev -t lib/main_dev.dart
```

📸 Screenshots on the device:

1. The home screen (light mode): logo, title, checklist, the red **DEV** corner banner.
2. Tick one checklist item: the counter changes ("1 of 5 done").
3. Settings (gear icon top right) → **Dark**: the whole app in dark mode.
4. The home screen in dark mode.
5. The app drawer / home screen of the phone: the app name "CCz Flutter Starter DEV".

Then stop the app and run the other flavours. Both should install **next to** the dev app:

```bash
flutter run --flavor uat -t lib/main_uat.dart     # 📸 home screen with the UAT banner
flutter run --flavor prod -t lib/main_prod.dart   # 📸 home screen, no banner
```

## 5. Large text

On the phone, set the system font size to the largest, open the app again. 📸 home and settings screens.

## 6. Integration test (Android)

```bash
flutter test integration_test --flavor dev   # 📸 the result
```

## 7. iOS (only with a Mac)

```bash
flutter run -t lib/main_dev.dart   # 📸 home screen on the simulator, light and dark
```

## 8. Clean command (in a copy of the folder)

Copy the whole project folder first, then in the copy:

```bash
dart run tool/starter.dart clean --name my_app --app-name "My App" --remove-example
flutter pub get
flutter analyze                      # 📸
flutter test --exclude-tags golden   # 📸
flutter run --flavor dev -t lib/main_dev.dart   # 📸 home screen: "My App", no logo, no checklist
```

Thank you!
