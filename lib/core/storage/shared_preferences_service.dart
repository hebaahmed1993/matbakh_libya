import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  const SharedPreferencesService(this._preferences);

  final SharedPreferences _preferences;

  bool? getBool(String key) {
    return _preferences.getBool(key);
  }

  Future<bool> setBool(String key, bool value) async {
    return await _preferences.setBool(key, value);
  }

  List<String> getStringList(String key) {
    return _preferences.getStringList(key) ?? <String>[];
  }

  Future<bool> setStringList(String key, List<String> value) async {
    return await _preferences.setStringList(key, value);
  }

  Future<bool> remove(String key) async {
    return await _preferences.remove(key);
  }

  bool containsKey(String key) {
    return _preferences.containsKey(key);
  }

  Future<bool> clear() async {
    return await _preferences.clear();
  }
}