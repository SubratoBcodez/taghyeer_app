import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:taghyeer_app_task/features/auth/controllers/auth_controller.dart';
import '../controllers/settings_controller.dart';
import '../../../core/utils/session_manager.dart';

class SettingsScreen extends GetView<SettingsController> {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
Get.lazyPut(()=>AuthController());
    final user = SessionManager.getUser();
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          if (user != null) _buildProfileCard(context, user),
          const SizedBox(height: 30),
          _buildSettingsTile(
            context,
            title: 'Appearance',
            subtitle: Obx(() => Text(controller.isDark ? 'Dark Mode' : 'Light Mode')),
            leading: Obx(() => Icon(
              controller.isDark ? Icons.dark_mode : Icons.light_mode,
              color: Colors.blueAccent,
            )),
            trailing: Obx(() => Switch(
              value: controller.isDark,
              onChanged: (_) => controller.toggleTheme(),
              activeColor: Colors.blueAccent,
            )),
          ),
          const SizedBox(height: 16),
          _buildSettingsTile(
            context,
            title: 'Logout',
            subtitle: const Text('Sign out of your account'),
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            onTap: () => _showLogoutDialog(context, controller),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context, dynamic user) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(settingsTypeIsDark(context) ? 0.2 : 0.03),
            blurRadius: 15,
          )
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundImage: user.image.isNotEmpty ? CachedNetworkImageProvider(user.image) : null,
            child: user.image.isEmpty ? const Icon(Icons.person) : null,
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                user.fullName,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                '@${user.username}',
                style: TextStyle(color: theme.textTheme.bodySmall?.color?.withOpacity(0.6)),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildSettingsTile(BuildContext context,
      {required String title, required Widget subtitle, required Widget leading, Widget? trailing, VoidCallback? onTap}) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: DefaultTextStyle(
          style: TextStyle(color: theme.textTheme.bodySmall?.color),
          child: subtitle,
        ),
        leading: leading,
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, SettingsController controller) {
    final theme = Theme.of(context);
    Get.dialog(
      Dialog(
        backgroundColor: theme.cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.logout_rounded, color: Colors.redAccent, size: 32),
              ),
              const SizedBox(height: 20),
              const Text(
                'Sign Out',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(
                'Are you sure you want to log out of your account?',
                textAlign: TextAlign.center,
                style: TextStyle(color: theme.textTheme.bodySmall?.color, height: 1.5),
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Get.back(),
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text('Cancel',
                          style: TextStyle(
                            color: theme.textTheme.bodySmall?.color,
                            fontWeight: FontWeight.bold,
                          )),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back();
                        controller.logout();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Logout', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }

  bool settingsTypeIsDark(BuildContext context) => Theme.of(context).brightness == Brightness.dark;
}