import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const bg = Color(0xFF17181B); // hitam keabu-abuan
  static const surface = Color(0xFF232428);
  static const accent = Color(0xFF6C8CFF);
  static const accent2 = Color(0xFF9B5CFF);
  static const danger = Color(0xFFFF6B6B);
  static const warn = Color(0xFFFFCB6B);
  static const ok = Color(0xFF8BE9A8);
  static const cyan = Color(0xFF7FDBFF);
  static const dim = Color(0x99FFFFFF);
}

class AppFonts {
  /// Font kode: JetBrains Mono (diunduh sekali lalu di-cache), cadangan monospace sistem.
  static TextStyle code({double size = 13.5, double height = 1.55, Color? color, FontWeight? weight}) {
    return GoogleFonts.jetBrainsMono(fontSize: size, height: height, color: color, fontWeight: weight)
        .copyWith(fontFamilyFallback: const ['monospace']);
  }

  /// Font antarmuka: Plus Jakarta Sans.
  static TextStyle ui({double size = 14, FontWeight weight = FontWeight.w500, Color? color, double? height, double? letterSpacing}) {
    return GoogleFonts.plusJakartaSans(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }
}

ThemeData buildTheme() {
  final base = ThemeData(brightness: Brightness.dark, useMaterial3: true, colorSchemeSeed: AppColors.accent);
  const transitions = PageTransitionsTheme(builders: {
    TargetPlatform.android: ZoomPageTransitionsBuilder(),
    TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
  });
  final text = GoogleFonts.plusJakartaSansTextTheme(base.textTheme).apply(bodyColor: Colors.white, displayColor: Colors.white);
  return base.copyWith(
    colorScheme: base.colorScheme.copyWith(surface: AppColors.surface, surfaceTint: Colors.transparent),
    scaffoldBackgroundColor: AppColors.bg,
    // Efek sentuh ringan (InkSparkle berbasis shader sering patah-patah di HP menengah).
    splashFactory: InkRipple.splashFactory,
    pageTransitionsTheme: transitions,
    visualDensity: VisualDensity.standard,
    textTheme: text,
    primaryTextTheme: text,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: const Color(0xF02C2E33),
      contentTextStyle: GoogleFonts.plusJakartaSans(fontSize: 13.5, fontWeight: FontWeight.w600, color: Colors.white),
      insetPadding: const EdgeInsets.fromLTRB(18, 0, 18, 104),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: const Color(0xF026272B),
      surfaceTintColor: Colors.transparent,
      textStyle: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0x33FFFFFF)),
      ),
    ),
    dividerTheme: const DividerThemeData(color: Color(0x1FFFFFFF), thickness: 1),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: Colors.cyanAccent,
      selectionColor: Color(0x556C8CFF),
      selectionHandleColor: Colors.cyanAccent,
    ),
  );
}
