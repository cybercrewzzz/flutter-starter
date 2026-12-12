/// Non-colour tokens. See docs/theme.md for when to use which step.
abstract final class Spacing {
  /// Between an icon and its label.
  static const double xs = 4;

  /// Between related items inside one group.
  static const double s = 8;

  /// Default padding inside cards and screens.
  static const double m = 16;

  /// Between groups.
  static const double l = 24;

  /// Between sections of a screen.
  static const double xl = 32;
}

abstract final class Radii {
  /// Chips, small controls.
  static const double s = 8;

  /// Cards, sheets, text fields.
  static const double m = 12;

  /// Large surfaces, the home header.
  static const double l = 20;
}
