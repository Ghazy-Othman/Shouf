import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:plat/constants/api_constant.dart';
import 'package:plat/models/user.dart';
import 'package:plat/services/api_helper.dart';
import 'package:plat/services/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileController extends GetxController {
  var user = Rxn<User>();
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchUserInfo();
  }

  Future<void> fetchUserInfo() async {
    try {
      isLoading.value = true;
      final res = await ApiHelper.get(
        "${ApiConstants.baseUrl}/profile",
        needAuth: true,
      );

      if (res.statusCode! >= 200 && res.statusCode! < 300) {
        final data = res.data['data']['user'];
        user.value = User.fromJson(data) ;
      } else {
        throw Exception("Failed to load profile");
      }
    } catch (e) {
      Get.snackbar("Error", "$e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateProfileImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {}
  }

  Future<void> logout() async {
    await AuthService.logout();
    Get.offAllNamed('/login');
  }
}
