import 'package:get/get.dart';

class PlansController extends GetxController {
  var selectedPlan = ''.obs;

  void selectPlan(String plan) {
    selectedPlan.value = plan;
    Get.snackbar(
      "Plan Selected",
      "You chose $plan",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Get.theme.primaryColor,
      colorText: Get.theme.colorScheme.primary,
    );
  }

  void startFreeTrial(String plan) {
    Get.snackbar(
      "Free Trial Activated",
      "7-day trial for $plan started!",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Get.theme.secondaryHeaderColor,
      colorText: Get.theme.colorScheme.secondary,
    );
  }
}
