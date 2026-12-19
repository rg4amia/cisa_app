import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const _bg = Color(0xFFFFFFFF);
  static const _surface = Color(0xFFFFFFFF);
  static const _surfaceSoft = Color(0xFFF0F2F7);
  static const _border = Color(0xFFE3E7EF);
  static const _borderStrong = Color(0xFFB9C4D6);
  static const _text = Color(0xFF10294A);
  static const _textMuted = Color(0xFF5E7088);
  static const _accent = Color(0xFF10294A);
  static const _accentSoft = Color(0xFFE6EAF1);
  static const _success = Color(0xFF4DCB8B);
  static const _warning = Color(0xFFF4C95D);
  static const _danger = Color(0xFFE76F51);

  static ThemeData get light {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: _accent,
          brightness: Brightness.light,
          surface: _surface,
          surfaceContainerHighest: _surfaceSoft,
        ).copyWith(
          primary: _accent,
          onPrimary: Colors.white,
          secondary: const Color(0xFF2F8F89),
          onSecondary: Colors.white,
          surface: _surface,
          onSurface: _text,
          onSurfaceVariant: _textMuted,
          surfaceContainerHighest: _surfaceSoft,
          outline: _border,
          outlineVariant: _borderStrong,
          error: _danger,
          onError: Colors.white,
        );

    final baseText = GoogleFonts.figtreeTextTheme();

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: scheme,
      scaffoldBackgroundColor: _bg,
      textTheme: baseText.copyWith(
        displayLarge: GoogleFonts.figtree(
          fontSize: 40,
          fontWeight: FontWeight.w800,
          height: 1.06,
          color: _text,
        ),
        displayMedium: GoogleFonts.figtree(
          fontSize: 32,
          fontWeight: FontWeight.w800,
          height: 1.08,
          color: _text,
        ),
        headlineLarge: GoogleFonts.figtree(
          fontSize: 28,
          fontWeight: FontWeight.w800,
          height: 1.1,
          color: _text,
        ),
        headlineMedium: GoogleFonts.figtree(
          fontSize: 24,
          fontWeight: FontWeight.w800,
          height: 1.12,
          color: _text,
        ),
        titleLarge: GoogleFonts.figtree(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          height: 1.2,
          color: _text,
        ),
        titleMedium: GoogleFonts.figtree(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          height: 1.2,
          color: _text,
        ),
        bodyLarge: GoogleFonts.figtree(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          height: 1.45,
          color: _text,
        ),
        bodyMedium: GoogleFonts.figtree(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          height: 1.45,
          color: _textMuted,
        ),
        bodySmall: GoogleFonts.figtree(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          height: 1.35,
          color: _textMuted,
        ),
        titleSmall: GoogleFonts.figtree(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          height: 1.2,
          color: _text,
        ),
        headlineSmall: GoogleFonts.figtree(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          height: 1.15,
          color: _text,
        ),
        labelLarge: GoogleFonts.figtree(
          fontSize: 15,
          fontWeight: FontWeight.w700,
          height: 1.15,
          color: _text,
        ),
        labelMedium: GoogleFonts.figtree(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          height: 1.15,
          color: _textMuted,
        ),
        labelSmall: GoogleFonts.figtree(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          height: 1.1,
          color: _textMuted,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: _bg,
        foregroundColor: _text,
        elevation: 0,
        centerTitle: false,
        scrolledUnderElevation: 0,
        toolbarHeight: 72,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        titleTextStyle: GoogleFonts.figtree(
          fontSize: 24,
          fontWeight: FontWeight.w800,
          color: _text,
        ),
      ),
      cardTheme: CardThemeData(
        color: _surfaceSoft,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: _accent,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(56),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
          textStyle: GoogleFonts.figtree(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _accent,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(56),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
          textStyle: GoogleFonts.figtree(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _text,
          minimumSize: const Size.fromHeight(56),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          textStyle: GoogleFonts.figtree(
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          side: const BorderSide(color: _borderStrong, width: 1),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: _accent,
          textStyle: GoogleFonts.figtree(
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _surfaceSoft,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),
        hintStyle: GoogleFonts.figtree(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: _textMuted,
        ),
        labelStyle: GoogleFonts.figtree(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: _text,
        ),
        helperStyle: GoogleFonts.figtree(
          fontSize: 13,
          fontWeight: FontWeight.w400,
          color: _textMuted,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: _borderStrong, width: 1.2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: _borderStrong, width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: _accent, width: 1.8),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: _danger, width: 1.8),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: _danger, width: 1.8),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.transparent,
        elevation: 0,
        indicatorColor: _accentSoft,
        labelTextStyle: WidgetStatePropertyAll(
          GoogleFonts.figtree(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: _text,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: _accent, size: 26);
          }
          return const IconThemeData(color: _textMuted, size: 26);
        }),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return _accent;
          }
          return _surface;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return _accentSoft;
          }
          return const Color(0xFFE6EAF1);
        }),
        trackOutlineColor: const WidgetStatePropertyAll(_border),
      ),
      dividerTheme: const DividerThemeData(
        color: _border,
        thickness: 1,
        space: 1,
      ),
      iconTheme: const IconThemeData(color: _text, size: 24),
      chipTheme: ChipThemeData(
        backgroundColor: _surfaceSoft,
        selectedColor: _accent,
        disabledColor: _surfaceSoft,
        side: const BorderSide(color: _border),
        shape: const StadiumBorder(),
        showCheckmark: false,
        labelStyle: GoogleFonts.figtree(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: _text,
        ),
        secondaryLabelStyle: GoogleFonts.figtree(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: _surface,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: _surface,
        dragHandleColor: _borderStrong,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: _surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        titleTextStyle: GoogleFonts.figtree(
          fontSize: 20,
          fontWeight: FontWeight.w800,
          color: _text,
        ),
        contentTextStyle: GoogleFonts.figtree(
          fontSize: 15,
          fontWeight: FontWeight.w400,
          height: 1.45,
          color: _textMuted,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: _text,
        contentTextStyle: GoogleFonts.figtree(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: _accent,
        inactiveTrackColor: _accentSoft,
        thumbColor: _accent,
        overlayColor: _accent.withValues(alpha: 0.12),
        trackHeight: 6,
      ),
      extensions: const <ThemeExtension<dynamic>>[
        _AppPalette(
          bg: _bg,
          surface: _surface,
          surfaceSoft: _surfaceSoft,
          border: _border,
          text: _text,
          textMuted: _textMuted,
          accent: _accent,
          accentSoft: _accentSoft,
          success: _success,
          warning: _warning,
          danger: _danger,
        ),
      ],
    );
  }

  static ThemeData get dark {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: const Color(0xFF8DB4FF),
          brightness: Brightness.dark,
        ).copyWith(
          primary: const Color(0xFF8DB4FF),
          onPrimary: const Color(0xFF0B1220),
          secondary: const Color(0xFF5ECFC8),
          onSecondary: const Color(0xFF0B1220),
          surface: const Color(0xFF0F172A),
          onSurface: const Color(0xFFF8FAFC),
          onSurfaceVariant: const Color(0xFF94A3B8),
          surfaceContainerHighest: const Color(0xFF1E293B),
          outline: const Color(0xFF334155),
          outlineVariant: const Color(0xFF475569),
          error: const Color(0xFFF28B74),
          onError: const Color(0xFF111827),
          errorContainer: const Color(0xFF43211C),
          onErrorContainer: const Color(0xFFFFD9D0),
        );

    final baseText = GoogleFonts.figtreeTextTheme();

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: const Color(0xFF0B1220),
      textTheme: baseText.copyWith(
        displayLarge: GoogleFonts.figtree(
          fontSize: 40,
          fontWeight: FontWeight.w800,
          height: 1.06,
          color: Colors.white,
        ),
        displayMedium: GoogleFonts.figtree(
          fontSize: 32,
          fontWeight: FontWeight.w800,
          height: 1.08,
          color: Colors.white,
        ),
        headlineLarge: GoogleFonts.figtree(
          fontSize: 28,
          fontWeight: FontWeight.w800,
          height: 1.1,
          color: Colors.white,
        ),
        headlineMedium: GoogleFonts.figtree(
          fontSize: 24,
          fontWeight: FontWeight.w800,
          height: 1.12,
          color: Colors.white,
        ),
        titleLarge: GoogleFonts.figtree(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          height: 1.2,
          color: Colors.white,
        ),
        titleMedium: GoogleFonts.figtree(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          height: 1.2,
          color: Colors.white,
        ),
        bodyLarge: GoogleFonts.figtree(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          height: 1.45,
          color: const Color(0xFFE2E8F0),
        ),
        bodyMedium: GoogleFonts.figtree(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          height: 1.45,
          color: const Color(0xFFCBD5E1),
        ),
        bodySmall: GoogleFonts.figtree(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          height: 1.35,
          color: const Color(0xFF94A3B8),
        ),
        titleSmall: GoogleFonts.figtree(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          height: 1.2,
          color: Colors.white,
        ),
        headlineSmall: GoogleFonts.figtree(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          height: 1.15,
          color: Colors.white,
        ),
        labelLarge: GoogleFonts.figtree(
          fontSize: 15,
          fontWeight: FontWeight.w700,
          height: 1.15,
          color: Colors.white,
        ),
        labelMedium: GoogleFonts.figtree(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          height: 1.15,
          color: const Color(0xFFCBD5E1),
        ),
        labelSmall: GoogleFonts.figtree(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          height: 1.1,
          color: const Color(0xFFCBD5E1),
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: const Color(0xFF0B1220),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        scrolledUnderElevation: 0,
        toolbarHeight: 72,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        titleTextStyle: GoogleFonts.figtree(
          fontSize: 24,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFF111B2F),
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: const BorderSide(color: Color(0xFF243248), width: 1),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFF8DB4FF),
          foregroundColor: const Color(0xFF0B1220),
          minimumSize: const Size.fromHeight(56),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
          textStyle: GoogleFonts.figtree(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF8DB4FF),
          foregroundColor: const Color(0xFF0B1220),
          minimumSize: const Size.fromHeight(56),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
          textStyle: GoogleFonts.figtree(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(56),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          textStyle: GoogleFonts.figtree(
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          side: const BorderSide(color: Color(0xFF475569), width: 1),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: const Color(0xFF8DB4FF),
          textStyle: GoogleFonts.figtree(
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF111B2F),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),
        hintStyle: GoogleFonts.figtree(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: const Color(0xFF94A3B8),
        ),
        labelStyle: GoogleFonts.figtree(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
        helperStyle: GoogleFonts.figtree(
          fontSize: 13,
          fontWeight: FontWeight.w400,
          color: const Color(0xFF94A3B8),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: Color(0xFF475569), width: 1.2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: Color(0xFF475569), width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: Color(0xFF8DB4FF), width: 1.8),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: Color(0xFFF28B74), width: 1.8),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: Color(0xFFF28B74), width: 1.8),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.transparent,
        elevation: 0,
        indicatorColor: const Color(0xFF1E293B),
        labelTextStyle: WidgetStatePropertyAll(
          GoogleFonts.figtree(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: Color(0xFF8DB4FF), size: 26);
          }
          return const IconThemeData(color: Color(0xFF94A3B8), size: 26);
        }),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const Color(0xFF8DB4FF);
          }
          return const Color(0xFF94A3B8);
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const Color(0xFF1E293B);
          }
          return const Color(0xFF243248);
        }),
        trackOutlineColor: const WidgetStatePropertyAll(Color(0xFF334155)),
      ),
      dividerTheme: const DividerThemeData(
        color: Color(0xFF243248),
        thickness: 1,
        space: 1,
      ),
      iconTheme: const IconThemeData(color: Colors.white, size: 24),
      chipTheme: ChipThemeData(
        backgroundColor: const Color(0xFF111B2F),
        selectedColor: const Color(0xFF8DB4FF),
        disabledColor: const Color(0xFF111B2F),
        side: const BorderSide(color: Color(0xFF243248)),
        shape: const StadiumBorder(),
        showCheckmark: false,
        labelStyle: GoogleFonts.figtree(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: const Color(0xFFE2E8F0),
        ),
        secondaryLabelStyle: GoogleFonts.figtree(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: const Color(0xFF0B1220),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Color(0xFF0F172A),
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: Color(0xFF0F172A),
        dragHandleColor: Color(0xFF475569),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: const Color(0xFF0F172A),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        titleTextStyle: GoogleFonts.figtree(
          fontSize: 20,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
        contentTextStyle: GoogleFonts.figtree(
          fontSize: 15,
          fontWeight: FontWeight.w400,
          height: 1.45,
          color: const Color(0xFFCBD5E1),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF1E293B),
        contentTextStyle: GoogleFonts.figtree(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: const Color(0xFF8DB4FF),
        inactiveTrackColor: const Color(0xFF1E293B),
        thumbColor: const Color(0xFF8DB4FF),
        overlayColor: const Color(0xFF8DB4FF).withValues(alpha: 0.16),
        trackHeight: 6,
      ),
      extensions: const <ThemeExtension<dynamic>>[
        _AppPalette(
          bg: Color(0xFF0B1220),
          surface: Color(0xFF0F172A),
          surfaceSoft: Color(0xFF111B2F),
          border: Color(0xFF243248),
          text: Colors.white,
          textMuted: Color(0xFFCBD5E1),
          accent: Color(0xFF8DB4FF),
          accentSoft: Color(0xFF1E293B),
          success: Color(0xFF4DCB8B),
          warning: Color(0xFFF4C95D),
          danger: Color(0xFFF28B74),
        ),
      ],
    );
  }
}

class _AppPalette extends ThemeExtension<_AppPalette> {
  const _AppPalette({
    required this.bg,
    required this.surface,
    required this.surfaceSoft,
    required this.border,
    required this.text,
    required this.textMuted,
    required this.accent,
    required this.accentSoft,
    required this.success,
    required this.warning,
    required this.danger,
  });

  final Color bg;
  final Color surface;
  final Color surfaceSoft;
  final Color border;
  final Color text;
  final Color textMuted;
  final Color accent;
  final Color accentSoft;
  final Color success;
  final Color warning;
  final Color danger;

  @override
  _AppPalette copyWith({
    Color? bg,
    Color? surface,
    Color? surfaceSoft,
    Color? border,
    Color? text,
    Color? textMuted,
    Color? accent,
    Color? accentSoft,
    Color? success,
    Color? warning,
    Color? danger,
  }) {
    return _AppPalette(
      bg: bg ?? this.bg,
      surface: surface ?? this.surface,
      surfaceSoft: surfaceSoft ?? this.surfaceSoft,
      border: border ?? this.border,
      text: text ?? this.text,
      textMuted: textMuted ?? this.textMuted,
      accent: accent ?? this.accent,
      accentSoft: accentSoft ?? this.accentSoft,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      danger: danger ?? this.danger,
    );
  }

  @override
  _AppPalette lerp(ThemeExtension<_AppPalette>? other, double t) {
    if (other is! _AppPalette) return this;
    return _AppPalette(
      bg: Color.lerp(bg, other.bg, t) ?? bg,
      surface: Color.lerp(surface, other.surface, t) ?? surface,
      surfaceSoft: Color.lerp(surfaceSoft, other.surfaceSoft, t) ?? surfaceSoft,
      border: Color.lerp(border, other.border, t) ?? border,
      text: Color.lerp(text, other.text, t) ?? text,
      textMuted: Color.lerp(textMuted, other.textMuted, t) ?? textMuted,
      accent: Color.lerp(accent, other.accent, t) ?? accent,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t) ?? accentSoft,
      success: Color.lerp(success, other.success, t) ?? success,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
      danger: Color.lerp(danger, other.danger, t) ?? danger,
    );
  }
}
