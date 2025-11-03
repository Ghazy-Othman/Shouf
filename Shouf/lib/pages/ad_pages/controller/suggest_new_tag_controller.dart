import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:plat/services/last/tags_service.dart';

class SuggestNewTagController extends GetxController {
  final tagController = TextEditingController();
  var isSubmitting = false.obs;
  var message = ''.obs;
  var matched = [].obs;
  ///
  Future<void> submitTag() async {
    final tagName = tagController.text.trim();

    if (tagName.isEmpty) {
      Get.snackbar("Validation", "Please enter a tag name");
      return;
    }

    try {
      message.value = '' ;
      matched.value = [];
      isSubmitting.value = true;
      final res = await TagService.suggestNewTag({"new_tag": tagName});
      message.value = res['message'] ;
      matched.value = res['matched'] ;
      tagController.clear();

    } catch (e) {
      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isSubmitting.value = false;
    }
  }

  @override
  void onClose() {
    tagController.dispose();
    super.onClose();
  }
}
