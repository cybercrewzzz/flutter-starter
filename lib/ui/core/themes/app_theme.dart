import 'package:flutter/material.dart';

import 'package:ccz_flutter_starter/ui/core/themes/app_colors.dart';
import 'package:ccz_flutter_starter/ui/core/themes/tokens.dart';

/// Builds Material 3 themes from the semantic roles.
///
/// The `ColorScheme` is written out from `AppColors` instead of `ColorScheme.fromSeed`: a seed
/// scheme may not contain the seed colour itself, so brand colours would drift.
abstract final class AppTheme {
  static ThemeData light() => _build(AppColors.light, Brightness.light);

  static ThemeData dark() => _build(AppColors.dark, Brightness.dark);

  static ThemeData _build(AppColors c, Brightness brightness) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: c.action,
      onPrimary: c.textOnAction,
      secondary: c.action,
      onSecondary: c.textOnAction,
      error: c.stateError,
      onError: c.background,
      surface: c.surface,
      onSurface: c.textPrimary,
      onSurfaceVariant: c.textSecondary,
      surfaceContainerLowest: c.background,
      surfaceContainerLow: c.surface,
      surfaceContainer: c.surface,
      surfaceContainerHigh: c.surfaceRaised,
      surfaceContainerHighest: c.surfaceRaised,
      outline: c.borderStrong,
      outlineVariant: c.divider,
    );

    final base = ThemeData(colorScheme: scheme, brightness: brightness);
    final text = base.textTheme.apply(bodyColor: c.textPrimary, displayColor: c.textPrimary);

    return base.copyWith(
      scaffoldBackgroundColor: c.background,
      textTheme: text,
      dividerTheme: DividerThemeData(color: c.divider, space: 1),
      cardTheme: CardThemeData(
        color: c.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Radii.m),
          side: BorderSide(color: c.divider),
        ),
      ),
      extensions: [c],
    );
  }
}
