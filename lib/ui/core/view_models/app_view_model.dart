import 'package:flutter/material.dart';

import 'package:ccz_flutter_starter/data/repositories/settings/settings_repository.dart';
import 'package:ccz_flutter_starter/utils/command.dart';
import 'package:ccz_flutter_starter/utils/result.dart';

/// App-wide state: the theme mode (system by default, the user's choice saved).
class AppViewModel extends ChangeNotifier {
  AppViewModel({required SettingsRepository settingsRepository}) : _settings = settingsRepository {
    setThemeMode = Command1<void, ThemeMode>(_setThemeMode);
  }

  final SettingsRepository _settings;

  late final Command1<void, ThemeMode> setThemeMode;

  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  /// Reads the saved theme mode. Called once before the first frame.
  Future<void> load() async {
    final result = await _settings.loadThemeMode();
    if (result case Ok(:final value)) {
      _themeMode = value;
      notifyListeners();
    }
  }

  // Optimistic update: show the new mode at once, go back if saving fails.
  Future<Result<void>> _setThemeMode(ThemeMode mode) async {
    final previous = _themeMode;
    _themeMode = mode;
    notifyListeners();
    final result = await _settings.saveThemeMode(mode);
    if (result is Error<void>) {
      _themeMode = previous;
      notifyListeners();
    }
    return result;
  }

  @override
  void dispose() {
    setThemeMode.dispose();
    super.dispose();
  }
}
