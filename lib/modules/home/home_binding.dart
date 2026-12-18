import 'package:get/get.dart';

import '../activity/activity_controller.dart';
import '../progress/progress_controller.dart';
import '../quiz/quiz_controller.dart';
import '../modules/module_annotations.dart';
import '../plan/plan_controller.dart';
import '../revision/srs_controller.dart';
import '../sync/sync_controller.dart';
import 'home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ActivityController(), permanent: true);
    Get.put(ProgressController());
    Get.put(QuizController());
    Get.put(SrsController(), permanent: true);
    Get.put(PlanController(), permanent: true);
    Get.put(ModuleAnnotationController(), permanent: true);
    Get.put(SyncController(), permanent: true);
    Get.put(HomeController());
  }
}
