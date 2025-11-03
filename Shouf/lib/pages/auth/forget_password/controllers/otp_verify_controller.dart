import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:plat/pages/auth/forget_password/reset_password_page.dart';

class OtpVerifyController extends GetxController {
  final String email;

  OtpVerifyController(this.email);

  var otp = ''.obs;
  var isLoading = false.obs;

  /// Simulate OTP verify
  Future<void> verifyOtp() async {
    if (otp.value.trim().length < 4) {
      Get.snackbar(
        'Error',
        'Please enter the OTP code',
        backgroundColor: const Color(0xFF2E8B57),
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;
      // TODO: Replace with API call to verify OTP
      await Future.delayed(const Duration(seconds: 2));

      Get.to(() => ResetPasswordPage(), arguments: {'email': email});
      Get.snackbar(
        'Success',
        'OTP verified',
        backgroundColor: const Color(0xFF2E8B57),
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'OTP verification failed: $e',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> resendOtp() async {
    try {
      isLoading.value = true;
      await Future.delayed(const Duration(seconds: 2));
      Get.snackbar(
        'Sent',
        'A new OTP was sent to $email',
        backgroundColor: const Color(0xFF2E8B57),
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to resend OTP',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
