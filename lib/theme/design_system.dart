import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  AppColors._();

  static const Color surface = Color(0xFFF8F9FA);
  static const Color background = Color(0xFFF8F9FA);
  static const Color primary = Color(0xFF005D90);
  static const Color primaryContainer = Color(0xFF0077B6);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color secondary = Color(0xFF8E4E14);
  static const Color surfaceVariant = Color(0xFFE1E3E4);
  static const Color onSurfaceVariant = Color(0xFF404850);
  static const Color outline = Color(0xFF707881);
  static const Color inverseSurface = Color(0xFF2E3132);
}

class AppSpacing {
  AppSpacing._();
  static const double unit = 4.0;
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
}

class AppRadii {
  AppRadii._();
  static const double sm = 4.0;
  static const double normal = 8.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
}

class AppTypography {
  AppTypography._();

  static TextStyle displayLg({Color? color}) => GoogleFonts.montserrat(
        fontSize: 40,
        fontWeight: FontWeight.w700,
        height: 48 / 40,
        letterSpacing: -0.02,
        color: color ?? Colors.black,
      );

  static TextStyle headlineLg({Color? color}) => GoogleFonts.montserrat(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        height: 40 / 32,
        color: color ?? Colors.black,
      );

  static TextStyle headlineLgMobile({Color? color}) => GoogleFonts.montserrat(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        height: 34 / 28,
        color: color ?? Colors.black,
      );

  static TextStyle bodyLg({Color? color}) => GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w400,
        height: 28 / 18,
        color: color ?? Colors.black,
      );

  static TextStyle bodyMd({Color? color}) => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 24 / 16,
        color: color ?? Colors.black,
      );

  static TextStyle labelMd({Color? color}) => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 20 / 14,
        letterSpacing: 0.05,
        color: color ?? Colors.black,
      );
}

class AppTheme {
  AppTheme._();

  static final ThemeData theme = ThemeData(
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      background: AppColors.background,
      surface: AppColors.surface,
    ),
    textTheme: TextTheme(
      displayLarge: AppTypography.displayLg(color: AppColors.onPrimary),
      headlineLarge: AppTypography.headlineLg(),
      bodyLarge: AppTypography.bodyLg(),
      bodyMedium: AppTypography.bodyMd(),
      labelLarge: AppTypography.labelMd(),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.lg)),
      ),
    ),
  );
}
