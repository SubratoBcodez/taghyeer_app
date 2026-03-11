import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../features/settings/controllers/settings_controller.dart';
import '../routes/app_routes.dart';
import '../core/utils/session_manager.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsController = Get.put(SettingsController());
    final initialRoute = SessionManager.isLoggedIn()
        ? AppRoutes.home
        : AppRoutes.login;

    return Obx(() => GetMaterialApp(
      title: 'Taghyeer App',
      debugShowCheckedModeBanner: false,
      themeMode: settingsController.themeMode.value,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: const Color(0xFF4A90E2),
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        cardColor: Colors.white,
        colorScheme: ColorScheme.light(
          primary: const Color(0xFF4A90E2),
          secondary: Colors.blueAccent,
          surface: Colors.white,
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF64B5F6),
        scaffoldBackgroundColor: const Color(0xFF121212),
        cardColor: const Color(0xFF1E1E1E),
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFF64B5F6),
          secondary: Colors.blueAccent,
          surface: const Color(0xFF1E1E1E),
        ),
      ),
      initialRoute: initialRoute,
      getPages: AppRoutes.pages,
    ));
  }
}