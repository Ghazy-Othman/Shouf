import 'package:get/get.dart';
import 'package:plat/constants/api_constant.dart';
import 'package:plat/services/api_helper.dart';

class MyAdsController extends GetxController {
  var myAds = [].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchMyAds();
  }

  ///
  Future<void> fetchMyAds() async {
    try {
      isLoading.value = true;
      final response = await ApiHelper.get(
        '${ApiConstants.baseUrl}/my-ads',
        needAuth: true,
      );
      print("-----------");
      print(response.data.toString());
      print("-----------");
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        final List<dynamic> data = response.data['data']['ads'];
        myAds.value = data;
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to load ads: $e");
    } finally {
      isLoading.value = false;
    }
  }

  ///
  Future<void> deleteAd(int adId) async {
    try {
      await ApiHelper.delete(
        '${ApiConstants.baseUrl}/ads/$adId',
        needAuth: true,
      );
      fetchMyAds();
      Get.snackbar("Deleted", "Ad removed successfully");
    } catch (e) {
      Get.snackbar("Error", "Failed to delete ad: $e");
    }
  }
}
