import 'package:flutter/material.dart';

import 'package:ccz_flutter_starter/data/services/key_value_service.dart';
import 'package:ccz_flutter_starter/utils/result.dart';

/// App settings. Abstract, so tests use a fake (testing/fakes/).
abstract class SettingsRepository {
  Future<Result<ThemeMode>> loadThemeMode();

  Future<Result<void>> saveThemeMode(ThemeMode mode);
}

class SettingsRepositoryLocal implements SettingsRepository {
  SettingsRepositoryLocal({required KeyValueService keyValueService}) : _store = keyValueService;

  static const _themeModeKey = 'theme_mode';

  final KeyValueService _store;

  @override
  Future<Result<ThemeMode>> loadThemeMode() async {
    final result = await _store.getString(_themeModeKey);
    switch (result) {
      case Ok(:final value):
        final mode = ThemeMode.values.where((m) => m.name == value).firstOrNull;
        return Result.ok(mode ?? ThemeMode.system);
      case Error(:final error):
        return Result.error(error);
    }
  }

  @override
  Future<Result<void>> saveThemeMode(ThemeMode mode) => _store.setString(_themeModeKey, mode.name);
}
