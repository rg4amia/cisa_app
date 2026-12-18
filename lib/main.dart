import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'app/app.dart';
import 'modules/modules/cisa_module_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await dotenv.load(fileName: '.env');
  } catch (_) {
    // L’app démarre sans .env; les valeurs peuvent venir du stockage local.
  }
  await CisaModuleRepository.create();
  runApp(const CisaApp());
}
