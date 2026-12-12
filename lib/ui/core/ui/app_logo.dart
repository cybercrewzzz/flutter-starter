import 'package:flutter/material.dart';

import 'package:ccz_flutter_starter/config/brand.dart';

/// The brand logo in the version for the current brightness; nothing when the brand has none.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 56});

  final double size;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final path = isDark ? Brand.logoDark : Brand.logoLight;
    if (path == null) return const SizedBox.shrink();
    return Image.asset(path, width: size, height: size, semanticLabel: '${Brand.appName} logo');
  }
}
