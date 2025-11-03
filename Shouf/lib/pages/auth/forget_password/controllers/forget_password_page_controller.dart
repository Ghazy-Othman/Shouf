import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:plat/pages/auth/forget_password/otp_verify_page.dart';

class ForgotPasswordController extends GetxController {
  var email = ''.obs;
  var isLoading = false.obs;

  /// Simulate sending OTP to email
  Future<void> sendOtp() async {
    if (email.value.trim().isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter your email',
        backgroundColor: const Color(0xFF2E8B57),
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;
      // TODO: Replace with real API call:
      // final res = await ApiService.post('/auth/forgot-password', data: {'email': email.value});
      await Future.delayed(const Duration(seconds: 2));

      // Simulate success — navigate to OTP page and pass email
      Get.to(() => OtpVerifyPage(), arguments: {'email': email.value});
      Get.snackbar(
        'Success',
        'OTP sent to ${email.value}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF2E8B57),
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to send OTP: $e',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
