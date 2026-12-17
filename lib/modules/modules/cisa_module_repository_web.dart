import 'cisa_modules.dart';

class CisaModuleRepository {
  CisaModuleRepository._();

  static Future<CisaModuleRepository> create() async {
    return CisaModuleRepository._();
  }

  Future<List<CisaModuleContent>> getModules() async {
    return cisaModules;
  }
}
