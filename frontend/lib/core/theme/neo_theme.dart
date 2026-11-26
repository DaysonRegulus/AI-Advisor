// lib/core/theme/neo_theme.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'neo_colors.dart';
import 'neo_decorations.dart';

class NeoTheme {
  static ThemeData get theme {
    final baseTextTheme = GoogleFonts.plusJakartaSansTextTheme();

    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: NeoColors.canvas,
      primaryColor: NeoColors.dark,
      colorScheme: const ColorScheme.light(
        primary: NeoColors.dark,
        secondary: NeoColors.lemon,
        surface: NeoColors.cardWhite,
        error: NeoColors.roseDark,
      ),
      textTheme: baseTextTheme.copyWith(
        displayLarge: baseTextTheme.displayLarge?.copyWith(
          fontWeight: FontWeight.w800,
          color: NeoColors.dark,
          letterSpacing: -0.5,
        ),
        headlineLarge: baseTextTheme.headlineLarge?.copyWith(
          fontWeight: FontWeight.w800,
          color: NeoColors.dark,
          letterSpacing: -0.5,
        ),
        headlineMedium: baseTextTheme.headlineMedium?.copyWith(
          fontWeight: FontWeight.w800,
          color: NeoColors.dark,
        ),
        headlineSmall: baseTextTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.w800,
          color: NeoColors.dark,
        ),
        titleLarge: baseTextTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w800,
          color: NeoColors.dark,
        ),
        titleMedium: baseTextTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: NeoColors.dark,
        ),
        bodyLarge: baseTextTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.w500,
          color: NeoColors.dark,
        ),
        bodyMedium: baseTextTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w500,
          color: NeoColors.dark,
        ),
        bodySmall: baseTextTheme.bodySmall?.copyWith(
          fontWeight: FontWeight.w600,
          color: NeoColors.mutedText,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        iconTheme: const IconThemeData(color: NeoColors.dark),
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 20,
          fontWeight: FontWeight.w800,
          color: NeoColors.dark,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: NeoColors.cardWhite,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: NeoDecorations.radiusSm,
          borderSide: const BorderSide(color: NeoColors.dark, width: 2.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: NeoDecorations.radiusSm,
          borderSide: const BorderSide(color: NeoColors.dark, width: 2.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: NeoDecorations.radiusSm,
          borderSide: const BorderSide(color: NeoColors.dark, width: 2.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: NeoDecorations.radiusSm,
          borderSide: const BorderSide(color: NeoColors.roseDark, width: 2.0),
        ),
        hintStyle: GoogleFonts.plusJakartaSans(
          color: NeoColors.lightText,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
