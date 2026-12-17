import 'package:flutter/material.dart';

import '../modules/cisa_modules.dart';
import 'module_shortcuts_stub.dart'
    if (dart.library.html) 'module_shortcuts_web.dart';

class ModuleShortcuts extends StatelessWidget {
  const ModuleShortcuts({super.key, required this.modules, required this.onOpen});

  final List<CisaModuleContent> modules;
  final ValueChanged<int> onOpen;

  @override
  Widget build(BuildContext context) {
    return buildModuleShortcuts(context, modules, onOpen);
  }
}
