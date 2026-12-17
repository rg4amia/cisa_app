import 'package:get/get.dart';

class HomeController extends GetxController {
  final currentIndex = 0.obs;
  final selectedModuleWeek = 1.obs;

  void changeTab(int index) => currentIndex.value = index;

  void openModules([int week = 1]) {
    selectedModuleWeek.value = week;
    currentIndex.value = 1;
  }
}
