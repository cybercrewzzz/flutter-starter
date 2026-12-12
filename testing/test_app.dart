import 'package:flutter/material.dart';

import 'package:ccz_flutter_starter/ui/core/themes/app_theme.dart';

/// Wraps a widget under test in the real themes, so colours and contrast are the app's own.
class TestApp extends StatelessWidget {
  const TestApp({super.key, required this.child, this.themeMode = ThemeMode.light});

  final Widget child;
  final ThemeMode themeMode;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      home: child,
    );
  }
}
