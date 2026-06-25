import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static const String _keyToken = "auth_token";
  static const String _keyUser = "cached_user";

  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> saveToken(String token) async {
    await _prefs?.setString(_keyToken, token);
  }

  static String? getToken() {
    return _prefs?.getString(_keyToken);
  }

  static Future<void> saveUser(String userJson) async {
    await _prefs?.setString(_keyUser, userJson);
  }

  static String? getUserJson() {
    return _prefs?.getString(_keyUser);
  }

  static Future<void> clear() async {
    await _prefs?.remove(_keyToken);
    await _prefs?.remove(_keyUser);
  }
}
