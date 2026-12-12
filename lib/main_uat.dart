import 'package:ccz_flutter_starter/app/bootstrap.dart';
import 'package:ccz_flutter_starter/config/app_config.dart';

/// `flutter run --flavor uat -t lib/main_uat.dart`
Future<void> main() => bootstrap(const AppConfig.uat());
