import 'package:flutter/painting.dart';

/// Layer 1: raw neutral colours. Only `ui/core/themes/` may import a palette; widgets read
/// semantic roles from `AppColors` instead.
abstract final class Neutral {
  static const white = Color(0xFFFFFFFF);
  static const s50 = Color(0xFFF8F9FA);
  static const s100 = Color(0xFFEEF0F3);
  static const s200 = Color(0xFFD9DCE1);
  static const s500 = Color(0xFF7C838E);
  static const s600 = Color(0xFF5F6673);
  static const s700 = Color(0xFF4B5563);
  static const s900 = Color(0xFF0F1115);

  // Dark surfaces ("obsidian") and their text greys.
  static const d300 = Color(0xFFA0A0B2);
  static const d400 = Color(0xFF858598);
  static const d500 = Color(0xFF6E6E82);
  static const d700 = Color(0xFF26262F);
  static const d800 = Color(0xFF12121A);
  static const d900 = Color(0xFF0A0A0F);
  static const d950 = Color(0xFF050508);
}
