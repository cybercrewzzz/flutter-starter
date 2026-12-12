import 'package:flutter_test/flutter_test.dart';

import 'package:ccz_flutter_starter/ui/core/themes/app_colors.dart';

/// Every colour pair the theme promises meets its WCAG 2.2 minimum in light and dark
/// (4.5:1 text, 3:1 control borders and filled controls). No rounding: 4.49 fails.
void main() {
  for (final (mode, colors) in [('light', AppColors.light), ('dark', AppColors.dark)]) {
    group('$mode theme', () {
      for (final pair in colors.contrastPairs) {
        test(pair.name, () {
          expect(
            pair.ratio,
            greaterThanOrEqualTo(pair.minimum),
            reason: '${pair.name} is ${pair.ratio.toStringAsFixed(2)}:1, needs ${pair.minimum}:1',
          );
        });
      }
    });
  }

  test('light and dark promise the same pairs', () {
    expect(
      AppColors.light.contrastPairs.map((p) => p.name).toList(),
      AppColors.dark.contrastPairs.map((p) => p.name).toList(),
    );
  });
}
