import 'package:flutter/foundation.dart';

/// The three flavours of the strategy: `dev` (SIT), `uat` (UAT) and `prod` (production).
enum Flavor { dev, uat, prod }

/// Everything that differs per flavour. Never put secrets here: every value ships inside the app.
@immutable
class AppConfig {
  const AppConfig({required this.flavor, required this.apiBaseUrl});

  /// Built from `dev`, talks to SIT.
  const AppConfig.dev() : this(flavor: Flavor.dev, apiBaseUrl: '');

  /// Built from `release/*`, talks to UAT.
  const AppConfig.uat() : this(flavor: Flavor.uat, apiBaseUrl: '');

  /// Built from the release tag, talks to production.
  const AppConfig.prod() : this(flavor: Flavor.prod, apiBaseUrl: '');

  final Flavor flavor;

  /// Base URL of your API, e.g. `https://api.example.com`. Must be HTTPS outside `dev`.
  /// Empty: the example feature uses its built-in sample data, so the app runs without a backend.
  final String apiBaseUrl;

  bool get usesSampleData => apiBaseUrl.isEmpty;
}
