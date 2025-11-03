import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:plat/models/ad.dart';
import 'package:plat/services/last/ads_service.dart';

class HomeController extends GetxController {
  var isLoading = true.obs;
  var ads = <Ad>[].obs;
  var filteredAds = <dynamic>[].obs;
  var topViewed = <dynamic>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchData();
  }

  ///
  Future<void> fetchData() async {
    isLoading.value = true;
    try {
      final res = await AdService().getAllAds();
      ads.value = res ;
      filteredAds = ads;
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        duration: const Duration(seconds: 4),
      );
      ads.clear();
    } finally {
      isLoading.value = false;
    }
  }

  void applyFilter(String value) {
    switch (value) {
      case 'views_desc':
        filteredAds.assignAll([...ads]..sort((a, b) => b.views - a.views));
        break;
      case 'views_asc':
        filteredAds.assignAll([...ads]..sort((a, b) => a.views - b.views));
        break;
      case 'date_desc':
        filteredAds.assignAll(
          [...ads]..sort((a, b) => b.date.compareTo(a.date)),
        );
        break;
      case 'date_asc':
        filteredAds.assignAll(
          [...ads]..sort((a, b) => a.date.compareTo(b.date)),
        );
        break;
      case 'tags':
        _openTagsDialog();
        break;
    }
  }

  void _openTagsDialog() async {
    final selectedTags = <String>[].obs;

    await Get.dialog(
      AlertDialog(
        title: const Text("Filter by tags"),
        content: SizedBox(
          width: double.maxFinite,
          child: Obx(
            () => Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                // TODO: Replace with API-loaded tags
                ...["Tech", "Fashion", "Food", "Services"].map((tag) {
                  final isSelected = selectedTags.contains(tag);
                  return ChoiceChip(
                    label: Text(tag),
                    selected: isSelected,
                    onSelected: (val) {
                      if (val) {
                        selectedTags.add(tag);
                      } else {
                        selectedTags.remove(tag);
                      }
                    },
                  );
                }),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              // Filter ads by tags
              // if (selectedTags.isEmpty) {
              //   filteredAds.assignAll(ads);
              // } else {
              //   filteredAds.assignAll(
              //     ads.where((ad) =>
              //         selectedTags.any((tag) => ad.tags.contains(tag))),
              //   );
              // }
              Get.back();
            },
            child: const Text("Done"),
          ),
        ],
      ),
    );
  }
}
