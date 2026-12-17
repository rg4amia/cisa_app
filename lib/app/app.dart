import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../modules/home/home_binding.dart';
import '../modules/home/home_page.dart';
import '../modules/settings/settings_controller.dart';
import '../theme/app_theme.dart';

class CisaApp extends StatelessWidget {
  const CisaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Get.put(SettingsController(), permanent: true);
    return Obx(
      () => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'CISA App',
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: settings.themeMode.value,
        home: const HomePage(),
        initialBinding: HomeBinding(),
      ),
    );
  }
}
