import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Tracks which course modules the learner has completed (persisted locally).
class ProgressController extends GetxController {
  static const _key = 'completed_modules';
  static const totalModules = 14;

  final completed = <int>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  bool isDone(int module) => completed.contains(module);

  int get doneCount => completed.length;

  double get ratio => totalModules == 0 ? 0 : doneCount / totalModules;

  /// First module not completed yet, or null when everything is done.
  int? get nextModule {
    for (var m = 1; m <= totalModules; m++) {
      if (!completed.contains(m)) return m;
    }
    return null;
  }

  Future<void> toggle(int module) async {
    if (!completed.remove(module)) completed.add(module);
    await _save();
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      completed.addAll((prefs.getStringList(_key) ?? const []).map(int.parse));
    } catch (_) {
      // Progress is optional; start empty if storage is unavailable.
    }
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_key, (completed.toList()..sort()).map((e) => '$e').toList());
    } catch (_) {}
  }
}
