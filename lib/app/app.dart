import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../modules/home/home_binding.dart';
import '../modules/home/home_page.dart';
import '../modules/settings/settings_controller.dart';
import '../theme/app_theme.dart';

class CisaApp extends StatelessWidget {
  const CisaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Get.put(SettingsController(), permanent: true);
    ThemeData withFont(ThemeData t, String family) =>
        t.copyWith(textTheme: GoogleFonts.getTextTheme(family, t.textTheme));
    return Obx(
      () => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'CISA App',
        theme: withFont(AppTheme.light, settings.fontFamily.value),
        darkTheme: withFont(AppTheme.dark, settings.fontFamily.value),
        themeMode: settings.themeMode.value,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(settings.textScale.value),
          ),
          child: child!,
        ),
        home: const HomePage(),
        initialBinding: HomeBinding(),
      ),
    );
  }
}
