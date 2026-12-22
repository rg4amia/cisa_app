import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../modules/home/home_binding.dart';
import '../modules/home/home_page.dart';
import '../modules/auth/login_page.dart';
import '../modules/settings/settings_controller.dart';
import '../services/clerk_config.dart';
import '../theme/app_theme.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'fr_FR': {
          'home': 'Accueil',
          'modules': 'Modules',
          'quiz': 'QCM',
          'revision': 'Révision',
          'settings': 'Réglages',
          'language': 'Langue',
          'torromow': 'CISA Torromow',
          'torromowSubtitle': 'Mémo rapide et astuces pour réviser.',
          'torromowSection1': 'Incidents, audit et continuité',
          'torromowSection2': 'Gouvernance, contrôle et processus',
          'torromowSection3': 'Évidence et qualité',
        },
        'en_US': {
          'home': 'Home',
          'modules': 'Modules',
          'quiz': 'MCQ',
          'revision': 'Review',
          'settings': 'Settings',
          'language': 'Language',
          'torromow': 'CISA Torromow',
          'torromowSubtitle': 'Quick mnemonics and revision cues.',
          'torromowSection1': 'Incidents, audit and continuity',
          'torromowSection2': 'Governance, control and process',
          'torromowSection3': 'Evidence and quality',
        },
      };
}

class CisaApp extends StatelessWidget {
  const CisaApp({super.key, this.loginGatePassed = false});

  /// L'écran de connexion a déjà été franchi lors d'un lancement précédent.
  final bool loginGatePassed;

  bool get showLogin => clerkEnabled && !loginGatePassed;

  @override
  Widget build(BuildContext context) {
    final settings = Get.put(SettingsController(), permanent: true);
    ThemeData withFont(ThemeData t, String family) =>
        t.copyWith(textTheme: GoogleFonts.getTextTheme(family, t.textTheme));
    return Obx(
      () => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'My Cisa',
        translations: AppTranslations(),
        locale: settings.locale.value,
        fallbackLocale: const Locale('fr', 'FR'),
        theme: withFont(AppTheme.light, settings.fontFamily.value),
        darkTheme: withFont(AppTheme.dark, settings.fontFamily.value),
        themeMode: settings.themeMode.value,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(settings.textScale.value),
          ),
          child: _AppVectorBackground(
            child: child ?? const SizedBox.shrink(),
          ),
        ),
        home: showLogin ? const LoginPage() : const HomePage(),
        initialBinding: showLogin ? null : HomeBinding(),
      ),
    );
  }
}

class _AppVectorBackground extends StatelessWidget {
  const _AppVectorBackground({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final color = theme.colorScheme.outline.withValues(alpha: isDark ? 0.22 : 0.18);
    final overlay = (isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark).copyWith(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: theme.scaffoldBackgroundColor,
      systemNavigationBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
    );
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlay,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ColoredBox(color: theme.scaffoldBackgroundColor),
          IgnorePointer(
            child: CustomPaint(painter: _VectorBackdropPainter(color)),
          ),
          child,
        ],
      ),
    );
  }
}

class _VectorBackdropPainter extends CustomPainter {
  _VectorBackdropPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final fill = Paint()..color = color.withValues(alpha: 0.08);
    final circles = <Offset>[
      Offset(size.width * 0.12, size.height * 0.16),
      Offset(size.width * 0.82, size.height * 0.10),
      Offset(size.width * 0.76, size.height * 0.78),
      Offset(size.width * 0.18, size.height * 0.86),
    ];
    for (final c in circles) {
      canvas.drawCircle(c, 86, fill);
      canvas.drawCircle(c, 86, paint);
    }

    final path = Path()
      ..moveTo(size.width * 0.02, size.height * 0.28)
      ..quadraticBezierTo(size.width * 0.28, size.height * 0.18, size.width * 0.44, size.height * 0.32)
      ..quadraticBezierTo(size.width * 0.60, size.height * 0.45, size.width * 0.96, size.height * 0.26)
      ..moveTo(size.width * 0.04, size.height * 0.72)
      ..quadraticBezierTo(size.width * 0.30, size.height * 0.60, size.width * 0.54, size.height * 0.74)
      ..quadraticBezierTo(size.width * 0.76, size.height * 0.88, size.width * 0.98, size.height * 0.70);
    canvas.drawPath(path, paint);

    const gridStep = 96.0;
    for (var x = 0.0; x < size.width; x += gridStep) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint..color = color.withValues(alpha: 0.06));
    }
  }

  @override
  bool shouldRepaint(_VectorBackdropPainter oldDelegate) => oldDelegate.color != color;
}
