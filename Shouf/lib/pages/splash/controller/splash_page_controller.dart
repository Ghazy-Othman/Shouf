import 'package:get/get.dart';
import 'package:plat/pages/auth/login_page.dart';
import 'package:plat/pages/onboarding/onboarding_page.dart';
import 'package:plat/screens/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashController extends GetxController {
  //
  Future<void> routeNext() async {
    final prefs = await SharedPreferences.getInstance();
    final seen = prefs.getBool('onboardingSeen') ?? false;
    if (seen) {
      //
      Get.offAll(() => LoginPage());
    } else {
      //
      Get.offAll(() => OnboardingPage());
    }
  }
}
