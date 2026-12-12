import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:ccz_flutter_starter/app/app.dart';
import 'package:ccz_flutter_starter/app/crash_reporter.dart';
import 'package:ccz_flutter_starter/config/app_config.dart';
import 'package:ccz_flutter_starter/data/repositories/settings/settings_repository.dart';
import 'package:ccz_flutter_starter/data/services/api_client.dart';
import 'package:ccz_flutter_starter/data/services/key_value_service.dart';
import 'package:ccz_flutter_starter/data/services/token_store.dart';
import 'package:ccz_flutter_starter/ui/core/view_models/app_view_model.dart';
// starter:example-start
import 'package:ccz_flutter_starter/data/repositories/checklist/checklist_repository.dart';
import 'package:ccz_flutter_starter/data/repositories/checklist/checklist_repository_local.dart';
import 'package:ccz_flutter_starter/data/repositories/checklist/checklist_repository_remote.dart';
// starter:example-end

/// Shared start-up for every flavour: error hooks, dependencies, saved settings, then the app.
Future<void> bootstrap(AppConfig config, {CrashReporter? crashReporter}) async {
  WidgetsFlutterBinding.ensureInitialized();

  final reporter = crashReporter ?? DebugCrashReporter(config);
  // Errors inside Flutter callbacks (build, layout, paint).
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    reporter.report(details.exception, details.stack, fatal: false);
  };
  // Errors outside Flutter callbacks (async code, platform channels).
  WidgetsBinding.instance.platformDispatcher.onError = (error, stack) {
    reporter.report(error, stack, fatal: true);
    return true;
  };

  final tokenStore = SecureTokenStore();
  final apiClient = ApiClient(baseUrl: config.apiBaseUrl, flavor: config.flavor, tokenStore: tokenStore);
  final settingsRepository = SettingsRepositoryLocal(keyValueService: KeyValueService());
  final appViewModel = AppViewModel(settingsRepository: settingsRepository);
  await appViewModel.load();

  runApp(
    MultiProvider(
      providers: [
        Provider<AppConfig>.value(value: config),
        Provider<TokenStore>.value(value: tokenStore),
        Provider<ApiClient>.value(value: apiClient),
        Provider<SettingsRepository>.value(value: settingsRepository),
        ChangeNotifierProvider<AppViewModel>.value(value: appViewModel),
        // starter:example-start
        Provider<ChecklistRepository>(
          create: (context) => config.usesSampleData
              ? ChecklistRepositoryLocal()
              : ChecklistRepositoryRemote(apiClient: context.read()),
        ),
        // starter:example-end
      ],
      child: App(config: config, viewModel: appViewModel),
    ),
  );
}
