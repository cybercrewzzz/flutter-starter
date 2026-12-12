# Theme

Three layers. Each one only talks to the layer next to it.

| Layer | Where | What |
| --- | --- | --- |
| 1. Palettes | `lib/ui/core/themes/palettes/` | Raw colours by hue (`Neutral`, `Crimson`, `Green`, `Amber`, `Sky`). Only the theme imports them. |
| 2. Roles | `lib/ui/core/themes/app_colors.dart` | `AppColors`, a `ThemeExtension` with roles named by meaning, in `light` and `dark`. |
| 3. Widgets | everywhere else | `context.colors.textSecondary`, never a palette or `Color(0x…)`. |

`AppTheme` (`app_theme.dart`) writes the Material `ColorScheme` out from the roles, so Material widgets (buttons,
checkboxes, app bars) use the same colours as your own widgets.

## Roles

| Group | Roles | Use for |
| --- | --- | --- |
| Surfaces | `background`, `surface`, `surfaceRaised` | Screen, cards, raised areas |
| Lines | `divider` (decorative), `borderStrong` (identifies a control, 3:1) | Separators, text-field outlines |
| Text | `textPrimary`, `textSecondary`, `textTertiary`, `textDisabled` | By importance; disabled is exempt from contrast |
| Action | `action`, `textOnAction` | Filled buttons, selected states |
| States | `stateError`, `stateWarning`, `stateSuccess`, `stateInfo` | Text and icons for states, readable on every surface |
| Gradient | `heroGradient` | One object: colours, stops, direction |
| Components | `components.flavorBanner`, `components.flavorBannerText` | Colours that belong to one component |

Adding a role: add the field, the constructor argument (required), both `light` and `dark` values, `copyWith`,
`lerp`, and its pairs in `contrastPairs`. The compiler tells you if a mode misses it; the contrast test tells you if a
pair is too weak.

## Contrast

`test/ui/core/themes/contrast_test.dart` checks every pair in `AppColors.contrastPairs`, in both modes:

- **4.5:1** for text on every surface (WCAG 2.2 SC 1.4.3).
- **3:1** for control borders and filled controls against their surroundings (SC 1.4.11).

There is no rounding: 4.49:1 fails. The widget tests also run Flutter's `textContrastGuideline` on real screens.

## Spacing and radius (`tokens.dart`)

| Token | Value | Use |
| --- | --- | --- |
| `Spacing.xs` | 4 | Icon to its label |
| `Spacing.s` | 8 | Items inside one group |
| `Spacing.m` | 16 | Padding inside cards and screens |
| `Spacing.l` | 24 | Between groups |
| `Spacing.xl` | 32 | Between sections |
| `Radii.s` | 8 | Chips, small controls |
| `Radii.m` | 12 | Cards, sheets, text fields |
| `Radii.l` | 20 | Large surfaces |

## Fonts

The starter uses the platform fonts. To use your brand font: add the files under `assets/fonts/`, declare them in
`pubspec.yaml` (`flutter: fonts:`), set `fontFamily` in `AppTheme`, and load the font in
`test/flutter_test_config.dart` with a `FontLoader`, so golden images show real text instead of boxes.

## Text size

Never turn off system text scaling for the whole app. If one widget must limit it, use
`TextScaler.clamp(maxScaleFactor: 2.0)` or more: WCAG 1.4.4 asks that text can grow to 200%. The home screen test
renders at 200% on a small phone and fails on overflow.
