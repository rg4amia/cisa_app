import 'package:get/get.dart';

import '../modules/cisa_module_repository.dart';
import '../modules/cisa_modules.dart';
import '../modules/module_detail_page.dart';

class HomeController extends GetxController {
  final currentIndex = 0.obs;
  final selectedModuleWeek = 1.obs;
  final modules = <CisaModuleContent>[].obs;
  final isLoadingModules = true.obs;
  final modulesError = RxnString();

  @override
  void onInit() {
    super.onInit();
    _loadModules();
  }

  void changeTab(int index) => currentIndex.value = index;

  void openModules([int week = 1]) {
    selectedModuleWeek.value = week;
    currentIndex.value = 1;
  }

  /// Opens a module's own page directly.
  void openModule(CisaModuleContent module) {
    selectedModuleWeek.value = module.week;
    Get.to(() => ModuleDetailPage(module: module));
  }

  /// Opens a module by number (no-op if modules are not loaded yet).
  void openModuleNumber(int number) {
    final match = modules.where((m) => m.module == number);
    if (match.isNotEmpty) openModule(match.first);
  }

  Future<void> _loadModules() async {
    try {
      modulesError.value = null;
      isLoadingModules.value = true;
      final repository = await CisaModuleRepository.create();
      modules.assignAll(await repository.getModules());
      if (modules.isNotEmpty) {
        selectedModuleWeek.value = modules.first.week;
      }
    } catch (_) {
      modulesError.value = 'Impossible de charger les modules locaux.';
    } finally {
      isLoadingModules.value = false;
    }
  }
}
