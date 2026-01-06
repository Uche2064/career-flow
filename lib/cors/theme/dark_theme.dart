import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  useMaterial3: true,

  primaryColor: AppColors.primary,
  scaffoldBackgroundColor: AppColors.backgroundDark,

  colorScheme: ColorScheme.dark(
    primary: AppColors.primary,
    secondary: AppColors.success,
    error: AppColors.error,
    surface: AppColors.backgroundDark,
  ),

  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.backgroundDark,
    foregroundColor: AppColors.textOnDark,
    elevation: 0,
  ),

  textTheme:  TextTheme(
     headlineLarge: GoogleFonts.poppins(
      color: AppColors.textPrimary,
      fontSize: 24,
      fontWeight: FontWeight.bold,
    ),
    headlineMedium: GoogleFonts.poppins(
      color: AppColors.textPrimary,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
    headlineSmall: GoogleFonts.poppins(
      color: AppColors.textPrimary,
      fontSize: 16,
      fontWeight: FontWeight.bold,
    ),
    titleLarge: GoogleFonts.poppins(
      color: AppColors.textPrimary,
      fontWeight: FontWeight.bold,
      fontSize: 20,
    ),
    titleMedium: GoogleFonts.poppins(
      color: AppColors.textPrimary,
      fontWeight: FontWeight.w600,
      fontSize: 16,
    ),
    titleSmall: GoogleFonts.poppins(
      color: AppColors.textPrimary,
      fontWeight: FontWeight.w600,
      fontSize: 14,
    ),
    bodyLarge: GoogleFonts.poppins(
      color: AppColors.textPrimary,
      fontSize: 14,
    ),
    bodyMedium: GoogleFonts.poppins(
      color: AppColors.textSecondary,
      fontSize: 12,
    ),
    bodySmall: GoogleFonts.poppins(
      color: AppColors.textSecondary,
      fontSize: 10,
    ),
  ),

  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: AppColors.primary,
    foregroundColor: Colors.white,
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  ),

  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Color(0xFF1F2933),
    hintStyle: GoogleFonts.poppins(
      color: AppColors.textSecondary,
      fontSize: 12,
    ),
    labelStyle: GoogleFonts.poppins(
      color: AppColors.textSecondary,
      fontSize: 12,
    ),
    prefixIconColor: AppColors.textSecondary,
    suffixIconColor: AppColors.textSecondary,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),

    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: AppColors.primary.withValues(alpha: 0.5),
        width: 2,
      ),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: AppColors.error,
        width: 2,
      ),
    ),

   

  ),
);
