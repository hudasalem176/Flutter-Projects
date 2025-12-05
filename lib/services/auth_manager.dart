import 'package:shared_preferences/shared_preferences.dart';

class AuthManager {
  static const String _kLoggedInKey = 'isLoggedIn';
  static const String _kUsernameKey = 'currentUsername';

  // Checks if a user is currently logged in
  static Future<bool> isLoggedIn() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_kLoggedInKey) ?? false;
  }

  // Logs the user in
  static Future<void> login(String username) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kLoggedInKey, true);
    await prefs.setString(_kUsernameKey, username);
  }

  // Logs the user out
  static Future<void> logout() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kLoggedInKey, false);
    await prefs.remove(_kUsernameKey);
  }

  // Retrieves the stored username
  static Future<String?> getUsername() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(_kUsernameKey);
  }
}