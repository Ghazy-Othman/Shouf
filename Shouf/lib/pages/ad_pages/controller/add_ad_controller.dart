import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:plat/models/tag.dart';
import 'package:plat/pages/ad_pages/ai_optimized_page.dart';
import 'package:plat/services/last/ads_service.dart';
import 'package:plat/services/last/ai_service.dart';
import 'package:plat/services/last/tags_service.dart';

class AddAdController extends GetxController {
  ///
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  ///
  var selectedTags = <Tag>[].obs;
  var tags = <Tag>[].obs;
  var isLoading = false.obs;
  var isLoadingTags = false.obs;
  var isAiLoading = false.obs;

  ///
  var images = <File>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchTags();
  }

  ///
  Future<void> fetchTags() async {
    try {
      isLoadingTags.value = true;
      tags.value = await TagService.getTags();
    } catch (e) {
      Get.snackbar("Error", e.toString(), backgroundColor: Colors.redAccent);
    } finally {
      isLoadingTags.value = false;
    }
  }

  ///
  Future<void> pickImages() async {
    final picker = ImagePicker();
    final pickedFiles = await picker.pickMultiImage();

    if (pickedFiles.isNotEmpty) {
      images.assignAll(pickedFiles.map((e) => File(e.path)));
    }
  }

  ///
  Future<void> submitAd() async {
    try {
      isLoading.value = true;
      if (images.isEmpty ||
          selectedTags.isEmpty ||
          titleController.text.isEmpty ||
          descriptionController.text.isEmpty) {
        Get.snackbar("Error", "Please fill in all fields");
        return;
      }
      //
      final Map<String, dynamic> data = {
        "title": titleController.text.trim(),
        "content": descriptionController.text.trim(),
      };
      for (int i = 0; i < selectedTags.length; i++) {
        data["tag_ids[$i]"] = selectedTags[i].id;
      }
      final files = <String, File>{};
      for (int i = 0; i < images.length; i++) {
        files["images[$i]"] = images[i];
      }

      await AdService().addAd(data, files: files);
      //
      Get.back(result: true);
      Get.snackbar(
        "Success",
        "Ad added successfully",
        backgroundColor: Colors.green[100],
      );
    } catch (e) {
      Get.snackbar("Error", e.toString(), backgroundColor: Colors.redAccent);
    } finally {
      isLoading.value = false;
    }
  }

  ///
  Future<void> optimizedAd() async {
    try {
      if (titleController.text.isEmpty || descriptionController.text.isEmpty) {
        Get.snackbar(
          "Error",
          "Please enter title and description first",
          backgroundColor: Colors.red[100],
        );
        return;
      }
      isAiLoading.value = true;
      final data = {
        "ad_text":
            "${titleController.text.trim()}\n${descriptionController.text.trim()}",
      };
      final response = await AIService.optimizedAdText(data);

      final aiResponse = response;
      final result = await Get.to(
        () => AIOptimizePage(
          originalTitle: titleController.text.trim(),
          originalContent: descriptionController.text.trim(),
          response: aiResponse,
        ),
      );

      if (result != null) {
        titleController.text = result['title'];
        descriptionController.text = result['content'];
      }
    } catch (e) {
      Get.snackbar("Error", e.toString(), backgroundColor: Colors.red[100]);
    } finally {
      isAiLoading.value = false;
    }
  }
}
