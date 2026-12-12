import 'package:shared_preferences/shared_preferences.dart';

import 'package:ccz_flutter_starter/utils/result.dart';

/// Simple settings (theme, onboarding seen). Not for critical data and never for tokens:
/// use [TokenStore] for those.
class KeyValueService {
  KeyValueService({SharedPreferencesAsync? preferences}) : _preferences = preferences ?? SharedPreferencesAsync();

  final SharedPreferencesAsync _preferences;

  Future<Result<String?>> getString(String key) async {
    try {
      return Result.ok(await _preferences.getString(key));
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  Future<Result<void>> setString(String key, String value) async {
    try {
      await _preferences.setString(key, value);
      return const Result.ok(null);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }
}
