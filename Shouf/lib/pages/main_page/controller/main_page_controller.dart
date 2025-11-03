//
import 'package:get/get.dart';

class MainController extends GetxController {
  /// currently selected bottom nav index
  final selectedIndex = 0.obs;

  /// switch tab
  void changeIndex(int index) => selectedIndex.value = index;
}
