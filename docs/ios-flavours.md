# iOS flavours (Xcode, once per project)

Android flavours are set up by `dart run tool/starter.dart platforms`. iOS flavours are Xcode schemes and build
configurations, which are safest to create in Xcode. Official guide: <https://docs.flutter.dev/deployment/flavors-ios>.
The short version, for the flavours `dev`, `uat` and `prod`:

1. Open `ios/Runner.xcworkspace` in Xcode.
2. **Schemes:** Product → Scheme → Manage Schemes. Duplicate `Runner` three times and name the copies `dev`, `uat` and
   `prod` (lower case: the `--flavor` value is the scheme name). Tick **Shared** for each.
3. **Build configurations:** select the Runner project → Info → Configurations. Duplicate `Debug`, `Profile` and
   `Release` for each flavour: `Debug-dev`, `Profile-dev`, `Release-dev`, and the same for `uat` and `prod`.
4. **Point each scheme at its configurations:** edit the `dev` scheme and set Run → `Debug-dev`, Profile →
   `Profile-dev`, Archive → `Release-dev`. Repeat for `uat` and `prod`.
5. **Bundle id and name per flavour:** Runner target → Build Settings. For each `*-dev` configuration set
   `PRODUCT_BUNDLE_IDENTIFIER` to your id + `.dev`, for `*-uat` to your id + `.uat`, and leave `*-prod` as is. Add a
   user-defined setting `APP_DISPLAY_NAME` per configuration (e.g. `My App DEV`) and set `CFBundleDisplayName` in
   `Info.plist` to `$(APP_DISPLAY_NAME)`.
6. **CocoaPods:** if `ios/Podfile` lists configurations, add the new ones (`'Debug-dev' => :debug`,
   `'Profile-dev' => :release`, `'Release-dev' => :release`, and so on), then run `pod install` in `ios/`.

Check:

```bash
flutter run --flavor dev -t lib/main_dev.dart
flutter run --flavor uat -t lib/main_uat.dart
```

The three apps install side by side, because each has its own bundle id. Commit the `ios/` changes, including the
shared schemes in `ios/Runner.xcodeproj/xcshareddata/xcschemes/`. CI then builds iOS with `--flavor dev`.
