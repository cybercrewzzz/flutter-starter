import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:ccz_flutter_starter/config/app_config.dart';
import 'package:ccz_flutter_starter/config/brand.dart';
import 'package:ccz_flutter_starter/routing/router.dart';
import 'package:ccz_flutter_starter/ui/core/themes/app_theme.dart';
import 'package:ccz_flutter_starter/ui/core/ui/flavor_banner.dart';
import 'package:ccz_flutter_starter/ui/core/view_models/app_view_model.dart';

/// The root widget: themes for light and dark, the router, and the flavour banner.
class App extends StatefulWidget {
  const App({super.key, required this.config, required this.viewModel});

  final AppConfig config;
  final AppViewModel viewModel;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final GoRouter _router = buildRouter();

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) => MaterialApp.router(
        title: Brand.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: widget.viewModel.themeMode,
        routerConfig: _router,
        builder: (context, child) => FlavorBanner(
          flavor: widget.config.flavor,
          child: child ?? const SizedBox.shrink(),
        ),
      ),
    );
  }
}
