import 'package:get/get.dart';
import 'package:plat/pages/auth/login_page.dart';
import 'package:plat/pages/main_page/main_page.dart';
import 'package:plat/pages/plans_page/plans_page.dart';
import 'package:plat/screens/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardItem {
  final String title;
  final String subtitle;
  final String asset;

  OnboardItem({
    required this.title,
    required this.subtitle,
    required this.asset,
  });
}

class OnboardingController extends GetxController {
  final pageIndex = 0.obs;

  final items = <OnboardItem>[
    OnboardItem(
      title: 'Find what you need',
      subtitle: 'Search thousands of local ads and discover new offers.',
      asset: 'assets/lottie/onboard_search.json',
    ),
    OnboardItem(
      title: 'Create ads easily',
      subtitle: 'Publish your product or service in a few taps.',
      asset: 'assets/lottie/onboard_post.json',
    ),
    OnboardItem(
      title: 'Smart tags & suggestions',
      subtitle: 'Tags and AI help your ad reach the right customers.',
      asset: 'assets/lottie/onboard_post.json',
    ),
  ].obs;

  ///
  Future<void> completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboardingSeen', true);
    Get.offAll(() => LoginPage());
  }
}
