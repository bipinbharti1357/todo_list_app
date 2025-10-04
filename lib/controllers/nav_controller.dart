import 'package:get/get.dart';

class NavController extends GetxController {
  // Index of current tab
  var selectedIndex = 0.obs;

  void changeTab(int index) {
    selectedIndex.value = index;
  }
}
