import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/auth/models/user_model.dart';
import '../constants/app_constants.dart';

class SessionManager {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> saveUser(UserModel user) async {
    await _prefs.setString(AppConstants.keyUser, jsonEncode(user.toJson()));
  }

  static UserModel? getUser() {
    final data = _prefs.getString(AppConstants.keyUser);
    if (data == null) return null;
    return UserModel.fromJson(jsonDecode(data));
  }

  static bool isLoggedIn() => _prefs.containsKey(AppConstants.keyUser);

  static Future<void> clearSession() async {
    await _prefs.remove(AppConstants.keyUser);
  }

  static Future<void> saveTheme(String theme) async {
    await _prefs.setString(AppConstants.keyTheme, theme);
  }

  static String getTheme() {
    return _prefs.getString(AppConstants.keyTheme) ?? 'light';
  }
}