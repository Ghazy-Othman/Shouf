import 'package:get/get.dart';
import 'package:plat/models/ad.dart';
import 'package:plat/services/last/ads_service.dart';


class AdDetailsController extends GetxController {
  final int adId;

  AdDetailsController(this.adId);

  var isLoading = true.obs;
  var ad = Rxn<Ad>();

  @override
  void onInit() {
    super.onInit();
    fetchAd();
  }

  Future<void> fetchAd() async {
    try {
      isLoading.value = true;
      final fetchedAd = await AdService().getAd(adId);
      ad.value = fetchedAd;
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
