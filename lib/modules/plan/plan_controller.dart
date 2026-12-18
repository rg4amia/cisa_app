import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../progress/progress_controller.dart';
import '../revision/srs_controller.dart';
import '../settings/settings_controller.dart';
import 'study_plan.dart';

/// Exam date (stored locally) and the study plan derived from it.
///
/// The plan is recomputed from what is still to do, so a missed day
/// automatically pushes its modules onto the remaining study days.
class PlanController extends GetxController {
  static const _key = 'exam_day';

  /// Day number of the exam, or null when no date is set.
  final examDay = RxnInt();

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  int get today => dayNumber(DateTime.now());

  /// Days from today to the exam (0 = today, negative = passed), null without date.
  int? get daysLeft => examDay.value == null ? null : examDay.value! - today;

  /// Reads observables: call it inside an `Obx`.
  List<PlanDay> get plan {
    final exam = examDay.value;
    if (exam == null) return const [];
    final done = Get.find<ProgressController>().completed;
    return StudyPlan.build(
      today: today,
      examDay: exam,
      remainingModules: [
        for (var m = 1; m <= ProgressController.totalModules; m++)
          if (!done.contains(m)) m,
      ],
      weekdays: Get.find<SettingsController>().studyDays.toSet(),
    );
  }

  Future<void> setExamDate(DateTime? date) async {
    examDay.value = date == null ? null : dayNumber(date);
    try {
      final prefs = await SharedPreferences.getInstance();
      if (date == null) {
        await prefs.remove(_key);
      } else {
        await prefs.setInt(_key, examDay.value!);
      }
    } catch (_) {}
  }

  Future<void> _load() async {
    try {
      examDay.value = (await SharedPreferences.getInstance()).getInt(_key);
    } catch (_) {}
  }
}
