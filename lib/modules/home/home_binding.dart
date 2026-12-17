import 'package:get/get.dart';

import '../progress/progress_controller.dart';
import '../quiz/quiz_controller.dart';
import 'home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ProgressController());
    Get.put(QuizController());
    Get.put(HomeController());
  }
}
