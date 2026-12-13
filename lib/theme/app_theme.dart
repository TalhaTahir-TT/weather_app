import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get theme {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        brightness: Brightness.light,
      ),
    );

    final textTheme = GoogleFonts.poppinsTextTheme(base.textTheme).apply(
      bodyColor: AppColors.textWhite,
      displayColor: AppColors.textWhite,
    );

    return base.copyWith(
      textTheme: textTheme,
      scaffoldBackgroundColor: AppColors.sky.first,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: Color(0x33FFFFFF),
        thickness: 1,
      ),
    );
  }

  // Reusable text styles
  static TextStyle get bigTemp => GoogleFonts.poppins(
        fontSize: 120,
        height: 1,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      );

  static TextStyle get cityTitle => GoogleFonts.poppins(
        fontSize: 34,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      );

  static TextStyle get condition => GoogleFonts.poppins(
        fontSize: 26,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      );

  static TextStyle get cardTitleDark => GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.textDark,
      );

  static TextStyle get label => GoogleFonts.poppins(
        fontSize: 14,
        color: AppColors.textMuted,
      );

  static TextStyle get value => GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      );
}
