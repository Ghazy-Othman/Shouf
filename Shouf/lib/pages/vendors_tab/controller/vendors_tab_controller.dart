import 'package:get/get.dart';
import 'package:plat/services/last/vendor_service.dart';

class VendorsController extends GetxController {
  var vendors = <dynamic>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchVendors();
  }

  Future<void> fetchVendors() async {
    try {
      isLoading.value = true;
      final response = await VendorService.getAllVendors();
      vendors.value = response;
    } catch (e) {
      Get.snackbar("Error", "Failed to load vendors: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
