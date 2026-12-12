import 'package:flutter/material.dart';

import 'package:ccz_flutter_starter/ui/core/themes/palettes/crimson.dart';
import 'package:ccz_flutter_starter/ui/core/themes/palettes/neutral.dart';
import 'package:ccz_flutter_starter/ui/core/themes/palettes/status.dart';

/// Layer 2: semantic colour roles, named by meaning, one instance per mode.
///
/// Every role is a required constructor argument, so a mode that misses a role does not compile.
/// Widgets read these through `context.colors`, never palettes or `Color(0x…)` values
/// (test/architecture_test.dart checks it).
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.background,
    required this.surface,
    required this.surfaceRaised,
    required this.divider,
    required this.borderStrong,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textDisabled,
    required this.action,
    required this.textOnAction,
    required this.stateError,
    required this.stateWarning,
    required this.stateSuccess,
    required this.stateInfo,
    required this.heroGradient,
    required this.components,
  });

  static const light = AppColors(
    background: Neutral.s50,
    surface: Neutral.white,
    surfaceRaised: Neutral.s100,
    divider: Neutral.s200,
    borderStrong: Neutral.s500,
    textPrimary: Neutral.s900,
    textSecondary: Neutral.s700,
    textTertiary: Neutral.s600,
    textDisabled: Neutral.s500,
    action: Crimson.s600,
    textOnAction: Neutral.white,
    stateError: Crimson.s800,
    stateWarning: Amber.s800,
    stateSuccess: Green.s800,
    stateInfo: Sky.s800,
    heroGradient: AppGradient(
      colors: [Neutral.white, Neutral.s100],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    components: ComponentColors(flavorBanner: Crimson.s800, flavorBannerText: Neutral.white),
  );

  static const dark = AppColors(
    background: Neutral.d950,
    surface: Neutral.d900,
    surfaceRaised: Neutral.d800,
    divider: Neutral.d700,
    borderStrong: Neutral.d500,
    textPrimary: Neutral.white,
    textSecondary: Neutral.d300,
    textTertiary: Neutral.d400,
    textDisabled: Neutral.d500,
    action: Crimson.s600,
    textOnAction: Neutral.white,
    stateError: Crimson.s400,
    stateWarning: Amber.s400,
    stateSuccess: Green.s400,
    stateInfo: Sky.s400,
    heroGradient: AppGradient(
      colors: [Neutral.d800, Neutral.d950],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    components: ComponentColors(flavorBanner: Crimson.s600, flavorBannerText: Neutral.white),
  );

  // Surfaces
  final Color background;
  final Color surface;
  final Color surfaceRaised;

  /// Decorative lines only (not checked for contrast).
  final Color divider;

  /// Borders that identify a control (text field outlines): at least 3:1.
  final Color borderStrong;

  // Text, by meaning
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;

  /// Disabled controls are exempt from WCAG contrast.
  final Color textDisabled;

  // Actions
  final Color action;
  final Color textOnAction;

  // States (usable as text on every surface)
  final Color stateError;
  final Color stateWarning;
  final Color stateSuccess;
  final Color stateInfo;

  final AppGradient heroGradient;

  /// Colours that belong to one component, kept apart from the general roles.
  final ComponentColors components;

  /// Every foreground/background pair this theme promises, with its WCAG 2.2 minimum:
  /// 4.5:1 for text (SC 1.4.3), 3:1 for control borders and filled controls (SC 1.4.11).
  List<ContrastPair> get contrastPairs {
    const text = 4.5;
    const nonText = 3.0;
    final surfaces = {'background': background, 'surface': surface, 'surfaceRaised': surfaceRaised};
    final texts = {
      'textPrimary': textPrimary,
      'textSecondary': textSecondary,
      'textTertiary': textTertiary,
      'stateError': stateError,
      'stateWarning': stateWarning,
      'stateSuccess': stateSuccess,
      'stateInfo': stateInfo,
    };
    return [
      for (final t in texts.entries)
        for (final s in surfaces.entries) ContrastPair('${t.key} on ${s.key}', t.value, s.value, text),
      for (final (i, stop) in heroGradient.colors.indexed)
        ContrastPair('textPrimary on heroGradient[$i]', textPrimary, stop, text),
      ContrastPair('textOnAction on action', textOnAction, action, text),
      ContrastPair('background on stateError (ColorScheme.onError)', background, stateError, text),
      ContrastPair('flavorBannerText on flavorBanner', components.flavorBannerText, components.flavorBanner, text),
      for (final s in surfaces.entries) ...[
        ContrastPair('borderStrong on ${s.key}', borderStrong, s.value, nonText),
        ContrastPair('action on ${s.key}', action, s.value, nonText),
      ],
    ];
  }

  @override
  AppColors copyWith({
    Color? background,
    Color? surface,
    Color? surfaceRaised,
    Color? divider,
    Color? borderStrong,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? textDisabled,
    Color? action,
    Color? textOnAction,
    Color? stateError,
    Color? stateWarning,
    Color? stateSuccess,
    Color? stateInfo,
    AppGradient? heroGradient,
    ComponentColors? components,
  }) {
    return AppColors(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceRaised: surfaceRaised ?? this.surfaceRaised,
      divider: divider ?? this.divider,
      borderStrong: borderStrong ?? this.borderStrong,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      textDisabled: textDisabled ?? this.textDisabled,
      action: action ?? this.action,
      textOnAction: textOnAction ?? this.textOnAction,
      stateError: stateError ?? this.stateError,
      stateWarning: stateWarning ?? this.stateWarning,
      stateSuccess: stateSuccess ?? this.stateSuccess,
      stateInfo: stateInfo ?? this.stateInfo,
      heroGradient: heroGradient ?? this.heroGradient,
      components: components ?? this.components,
    );
  }

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppColors(
      background: mix(background, other.background),
      surface: mix(surface, other.surface),
      surfaceRaised: mix(surfaceRaised, other.surfaceRaised),
      divider: mix(divider, other.divider),
      borderStrong: mix(borderStrong, other.borderStrong),
      textPrimary: mix(textPrimary, other.textPrimary),
      textSecondary: mix(textSecondary, other.textSecondary),
      textTertiary: mix(textTertiary, other.textTertiary),
      textDisabled: mix(textDisabled, other.textDisabled),
      action: mix(action, other.action),
      textOnAction: mix(textOnAction, other.textOnAction),
      stateError: mix(stateError, other.stateError),
      stateWarning: mix(stateWarning, other.stateWarning),
      stateSuccess: mix(stateSuccess, other.stateSuccess),
      stateInfo: mix(stateInfo, other.stateInfo),
      heroGradient: t < 0.5 ? heroGradient : other.heroGradient,
      components: ComponentColors(
        flavorBanner: mix(components.flavorBanner, other.components.flavorBanner),
        flavorBannerText: mix(components.flavorBannerText, other.components.flavorBannerText),
      ),
    );
  }
}

/// A gradient as one theme value, so a widget gets colours, stops and direction from the theme.
@immutable
class AppGradient {
  const AppGradient({required this.colors, this.stops, required this.begin, required this.end});

  final List<Color> colors;
  final List<double>? stops;
  final Alignment begin;
  final Alignment end;

  LinearGradient toLinearGradient() => LinearGradient(colors: colors, stops: stops, begin: begin, end: end);
}

/// Component-only colours.
@immutable
class ComponentColors {
  const ComponentColors({required this.flavorBanner, required this.flavorBannerText});

  /// The DEV / UAT corner banner.
  final Color flavorBanner;
  final Color flavorBannerText;
}

/// One promised contrast: [foreground] on [background] must reach [minimum] (WCAG ratio).
@immutable
class ContrastPair {
  const ContrastPair(this.name, this.foreground, this.background, this.minimum);

  final String name;
  final Color foreground;
  final Color background;
  final double minimum;

  /// WCAG 2.2 contrast ratio: (lighter + 0.05) / (darker + 0.05) of the relative luminances.
  double get ratio {
    final a = foreground.computeLuminance();
    final b = background.computeLuminance();
    final lighter = a > b ? a : b;
    final darker = a > b ? b : a;
    return (lighter + 0.05) / (darker + 0.05);
  }
}

/// `context.colors.textSecondary` in widgets.
extension AppColorsContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
