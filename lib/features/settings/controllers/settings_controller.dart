import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/session_manager.dart';
import '../../auth/controllers/auth_controller.dart';

class SettingsController extends GetxController {
  final themeMode = ThemeMode.light.obs;

  @override
  void onInit() {
    super.onInit();
    final savedTheme = SessionManager.getTheme();
    themeMode.value =
    savedTheme == 'dark' ? ThemeMode.dark : ThemeMode.light;
  }

  void toggleTheme() async {
    if (themeMode.value == ThemeMode.light) {
      themeMode.value = ThemeMode.dark;
      await SessionManager.saveTheme('dark');
    } else {
      themeMode.value = ThemeMode.light;
      await SessionManager.saveTheme('light');
    }
  }

  bool get isDark => themeMode.value == ThemeMode.dark;

  void logout() {
    Get.find<AuthController>().logout();
  }
}