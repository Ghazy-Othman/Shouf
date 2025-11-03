import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BecomeVendorController extends GetxController {
  final formKey = GlobalKey<FormState>();

  final shopNameController = TextEditingController();
  final addressController = TextEditingController();
  final descriptionController = TextEditingController();
  final phoneController = TextEditingController();
  final websiteController = TextEditingController();
  final facebookController = TextEditingController();
  final instagramController = TextEditingController();

  var isLoading = false.obs;
  var logoImage = Rx<File?>(null);
  var selectedPlan = "".obs;

  void pickImage() {
    // TODO: Implement image picker
  }

  void submitForm() {
    if (!formKey.currentState!.validate()) return;
    if (selectedPlan.isEmpty) {
      Get.snackbar("Error", "Please choose a plan first");
      return;
    }

    isLoading.value = true;

    // TODO: Implement API submission

    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      Get.snackbar("Success", "Vendor account created successfully!");
      Get.offAllNamed('/home');
    });
  }
}
