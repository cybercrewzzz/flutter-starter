import 'package:ccz_flutter_starter/app/bootstrap.dart';
import 'package:ccz_flutter_starter/config/app_config.dart';

/// `flutter run --flavor prod -t lib/main_prod.dart`
Future<void> main() => bootstrap(const AppConfig.prod());
