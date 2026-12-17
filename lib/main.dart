import 'package:flutter/material.dart';

import 'app/app.dart';
import 'modules/modules/cisa_module_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CisaModuleRepository.create();
  runApp(const CisaApp());
}
