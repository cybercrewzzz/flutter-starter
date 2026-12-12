import 'package:flutter/material.dart';

import 'package:ccz_flutter_starter/config/app_config.dart';
import 'package:ccz_flutter_starter/ui/core/themes/app_colors.dart';

/// A corner banner on `dev` and `uat` builds, so nobody mistakes a test build for the store app.
class FlavorBanner extends StatelessWidget {
  const FlavorBanner({super.key, required this.flavor, required this.child});

  final Flavor flavor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (flavor == Flavor.prod) return child;
    final colors = context.colors.components;
    return Banner(
      message: flavor.name.toUpperCase(),
      location: BannerLocation.topEnd,
      color: colors.flavorBanner,
      textStyle: TextStyle(color: colors.flavorBannerText, fontSize: 11, fontWeight: FontWeight.w700),
      child: child,
    );
  }
}
