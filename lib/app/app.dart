import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../modules/home/home_binding.dart';
import '../modules/home/home_page.dart';
import '../modules/modules/modules_page.dart';
import '../modules/quiz/quiz_page.dart';
import '../modules/revision/revision_page.dart';
import '../modules/settings/settings_page.dart';
import '../theme/app_theme.dart';

class CisaApp extends StatelessWidget {
  const CisaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CISA Coach',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      initialBinding: HomeBinding(),
      home: const HomePage(),
      getPages: [
        GetPage(name: '/home', page: () => const HomePage()),
        GetPage(name: '/modules', page: () => const ModulesPage()),
        GetPage(name: '/quiz', page: () => const QuizPage()),
        GetPage(name: '/revision', page: () => const RevisionPage()),
        GetPage(name: '/settings', page: () => const SettingsPage()),
      ],
    );
  }
}
