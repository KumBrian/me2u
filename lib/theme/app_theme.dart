import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        onPrimary: AppColors.onPrimary,
        primaryContainer: AppColors.primaryContainer,
        onPrimaryContainer: AppColors.onPrimaryContainer,
        secondary: AppColors.secondary,
        onSecondary: AppColors.onSecondary,
        secondaryContainer: AppColors.secondaryContainer,
        onSecondaryContainer: AppColors.onSecondaryContainer,
        tertiary: AppColors.tertiary,
        onTertiary: AppColors.onTertiary,
        tertiaryContainer: AppColors.tertiaryContainer,
        onTertiaryContainer: AppColors.onTertiaryContainer,
        error: AppColors.error,
        onError: AppColors.onError,
        errorContainer: AppColors.errorContainer,
        onErrorContainer: AppColors.onErrorContainer,
        background: AppColors.background,
        onBackground: AppColors.onSurface,
        surface: AppColors.surface,
        onSurface: AppColors.onSurface,
        surfaceVariant: AppColors.surfaceContainerHigh,
        onSurfaceVariant: AppColors.onSurfaceVariant,
        outline: AppColors.outline,
        outlineVariant: AppColors.outlineVariant,
      ),
      scaffoldBackgroundColor: AppColors.background,
      textTheme: GoogleFonts.manropeTextTheme(ThemeData.dark().textTheme).copyWith(
        displayLarge: GoogleFonts.manrope(color: AppColors.onSurface, fontWeight: FontWeight.w800),
        displayMedium: GoogleFonts.manrope(color: AppColors.onSurface, fontWeight: FontWeight.w800),
        displaySmall: GoogleFonts.manrope(color: AppColors.onSurface, fontWeight: FontWeight.w800),
        headlineLarge: GoogleFonts.manrope(color: AppColors.onSurface, fontWeight: FontWeight.w800),
        headlineMedium: GoogleFonts.manrope(color: AppColors.onSurface, fontWeight: FontWeight.w800),
        headlineSmall: GoogleFonts.manrope(color: AppColors.onSurface, fontWeight: FontWeight.w800),
        titleLarge: GoogleFonts.manrope(color: AppColors.onSurface, fontWeight: FontWeight.bold),
        titleMedium: GoogleFonts.manrope(color: AppColors.onSurface, fontWeight: FontWeight.bold),
        titleSmall: GoogleFonts.manrope(color: AppColors.onSurface, fontWeight: FontWeight.bold),
        bodyLarge: GoogleFonts.manrope(color: AppColors.onSurface),
        bodyMedium: GoogleFonts.manrope(color: AppColors.onSurface),
        bodySmall: GoogleFonts.manrope(color: AppColors.onSurface),
        labelLarge: GoogleFonts.manrope(color: AppColors.onSurfaceVariant, fontWeight: FontWeight.bold),
        labelMedium: GoogleFonts.manrope(color: AppColors.onSurfaceVariant, fontWeight: FontWeight.bold),
        labelSmall: GoogleFonts.manrope(color: AppColors.onSurfaceVariant, fontWeight: FontWeight.bold),
      ),
    );
  }
}
