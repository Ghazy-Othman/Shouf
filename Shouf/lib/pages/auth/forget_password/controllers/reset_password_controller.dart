import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResetPasswordController extends GetxController {
  final String email;

  ResetPasswordController(this.email);

  var password = ''.obs;
  var confirmPassword = ''.obs;
  var isLoading = false.obs;
  var obscure = true.obs;

  Future<void> resetPassword() async {
    if (password.value.trim().length < 6) {
      Get.snackbar(
        'Error',
        'Password must be at least 6 characters',
        backgroundColor: const Color(0xFF2E8B57),
        colorText: Colors.white,
      );
      return;
    }
    if (password.value != confirmPassword.value) {
      Get.snackbar(
        'Error',
        'Passwords do not match',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;
      // TODO: call API to reset password, pass email, otp (if required), new password
      await Future.delayed(const Duration(seconds: 2));

      Get.snackbar(
        'Success',
        'Password reset successfully',
        backgroundColor: const Color(0xFF2E8B57),
        colorText: Colors.white,
      );
      // go back to login
      Get.offAllNamed('/login');
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to reset password: $e',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void toggleObscure() => obscure.value = !obscure.value;
}
