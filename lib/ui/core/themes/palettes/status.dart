import 'package:flutter/painting.dart';

/// Layer 1: status hues. `s800` is the darker shade for text on light backgrounds, `s400` the
/// brighter shade for text on dark backgrounds.
abstract final class Green {
  static const s400 = Color(0xFF4EC94E);
  static const s800 = Color(0xFF1D7A35);
}

abstract final class Amber {
  static const s400 = Color(0xFFF59E0B);
  static const s800 = Color(0xFF9A5800);
}

abstract final class Sky {
  static const s400 = Color(0xFF38BDF8);
  static const s800 = Color(0xFF0B6A9B);
}
