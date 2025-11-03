import 'package:get/get.dart';
import 'package:plat/models/ai_ad_response.dart';

class AIOptimizeController extends GetxController {
  final AIAdResponse response;
  final String originalTitle;
  final String originalContent;

  AIOptimizeController({
    required this.response,
    required this.originalTitle,
    required this.originalContent,
  });

  /// Reactive state
  var selectedTitle = "".obs;
  var selectedContent = "".obs;
  var selectedBullets = <String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    selectedTitle.value = originalTitle;
    selectedContent.value = originalContent;
  }

  void chooseTitle(String title) {
    selectedTitle.value = title;
  }

  void chooseContent(String content) {
    selectedContent.value = content;
  }

  void toggleBullet(String bullet) {
    if (selectedBullets.contains(bullet)) {
      selectedBullets.remove(bullet);
    } else {
      selectedBullets.add(bullet);
    }
  }

  Map<String, String> buildResult() {
    final content =
        "${selectedContent.value}\n\n${selectedBullets.join("\n")}";
    return {
      "title": selectedTitle.value,
      "content": content,
    };
  }
}
