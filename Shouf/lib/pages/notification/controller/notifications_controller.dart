import 'package:get/get.dart';
import 'package:plat/models/notification.dart';
import 'package:plat/services/last/notification_service.dart';

class NotificationController extends GetxController {
  var isLoading = true.obs;
  var notifications = <NotificationModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  Future<void> fetchNotifications() async {
    try {
      isLoading.value = true;
      await Future.delayed(Duration(seconds: 2));
      final res = await NotificationService.getNotifications();
      notifications.value = res ;
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
