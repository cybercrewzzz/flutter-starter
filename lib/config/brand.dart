/// Branding. `dart run tool/starter.dart clean` rewrites this file for your project.
abstract final class Brand {
  static const String appName = 'CCz Flutter Starter';

  /// Logo for light backgrounds, or null for none.
  static const String? logoLight = 'assets/brand/logo_light.png';

  /// Logo for dark backgrounds, or null for none.
  static const String? logoDark = 'assets/brand/logo_dark.png';

  /// Shown under the title on the home screen, or null for none.
  static const String? tagline = 'Built by Cyber Crewz. Follows the Strategy Hub Flutter strategy.';
}
