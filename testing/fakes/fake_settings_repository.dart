import 'package:flutter/material.dart';

import 'package:ccz_flutter_starter/data/repositories/settings/settings_repository.dart';
import 'package:ccz_flutter_starter/utils/result.dart';

/// In-memory settings for tests. Set [saveError] to make saving fail.
class FakeSettingsRepository implements SettingsRepository {
  FakeSettingsRepository({this.themeMode = ThemeMode.system, this.saveError});

  ThemeMode themeMode;
  Exception? saveError;

  @override
  Future<Result<ThemeMode>> loadThemeMode() async => Result.ok(themeMode);

  @override
  Future<Result<void>> saveThemeMode(ThemeMode mode) async {
    final error = saveError;
    if (error != null) return Result.error(error);
    themeMode = mode;
    return const Result.ok(null);
  }
}
