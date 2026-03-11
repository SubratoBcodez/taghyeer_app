import 'package:get/get.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/network/api_client.dart';
import '../../../core/utils/session_manager.dart';
import '../models/user_model.dart';
import '../../../routes/app_routes.dart';

class AuthController extends GetxController {
  final isLoading = false.obs;
  final errorMessage = ''.obs;
  var isPasswordVisible = false.obs;

  void toggleVisibility() => isPasswordVisible.value = !isPasswordVisible.value;

  Future<void> login(String username, String password) async {
    if (username.isEmpty || password.isEmpty) {
      errorMessage.value = 'Please fill in all fields';
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await ApiClient.post(AppConstants.loginUrl, {
        'username': username,
        'password': password,
        'expiresInMins': 30,
      });

      final user = UserModel.fromJson(response);
      await SessionManager.saveUser(user);
      Get.offAllNamed(AppRoutes.home);
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await SessionManager.clearSession();
    Get.offAllNamed(AppRoutes.login);
  }
}