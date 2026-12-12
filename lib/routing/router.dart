import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'package:ccz_flutter_starter/routing/routes.dart';
import 'package:ccz_flutter_starter/ui/home/home_sections.dart';
import 'package:ccz_flutter_starter/ui/home/widgets/home_screen.dart';
import 'package:ccz_flutter_starter/ui/settings/widgets/settings_screen.dart';

/// go_router configuration. Screens get their view models here (dependency injection at the route).
GoRouter buildRouter() {
  return GoRouter(
    initialLocation: Routes.home,
    routes: [
      GoRoute(
        path: Routes.home,
        builder: (context, state) => HomeScreen(sections: homeSections(context)),
      ),
      GoRoute(
        path: Routes.settings,
        builder: (context, state) => SettingsScreen(viewModel: context.read(), config: context.read()),
      ),
    ],
  );
}
