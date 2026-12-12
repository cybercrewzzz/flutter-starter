import 'package:ccz_flutter_starter/app/bootstrap.dart';
import 'package:ccz_flutter_starter/config/app_config.dart';

/// Default entry point (used by tools that don't pass `-t`). Runs the dev configuration.
/// Prefer the explicit `main_<flavour>.dart` files.
Future<void> main() => bootstrap(const AppConfig.dev());
