import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:plat/pages/vendor_choice_page.dart';
import 'package:plat/services/auth_service.dart';

class RegisterController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var isLoading = false.obs;
  var avatar = Rx<File?>(null);

  /// Pick image from gallery or camera
  Future<void> pickAvatar() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      avatar.value = File(picked.path);
    }
  }

  /// Register Method
  Future<void> register() async {
    // if (nameController.text.isEmpty ||
    //     emailController.text.isEmpty ||
    //     passwordController.text.isEmpty) {
    //   Get.snackbar("Error", "Please fill all fields" , backgroundColor: Colors.red[300]);
    //   return;
    // }

    isLoading.value = true;
    try {

      Get.offAll(() => VendorChoicePage()) ;
      // final errorMessage = await AuthService.register(
      //   nameController.text.trim(),
      //   emailController.text.trim(),
      //   passwordController.text.trim(),
      // );
      //
      // if (errorMessage == null) {
      //   Get.offAllNamed('/home');
      // } else {
      //   Get.snackbar("Error", errorMessage);
      // }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
