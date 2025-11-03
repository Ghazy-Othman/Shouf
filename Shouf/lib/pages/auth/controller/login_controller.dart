import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:plat/services/auth_service.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final String role = "user";

  var isLoading = false.obs;

  Future<void> login() async {
    isLoading.value = true;

    final errorMessage = await AuthService.login(
      emailController.text.trim(),
      passwordController.text,
      role,
    );

    isLoading.value = false;

    if (errorMessage == null) {
      Get.offAllNamed('/home');
    } else {
      Get.snackbar(
        "Login Failed",
        errorMessage,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.error,
      );
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
