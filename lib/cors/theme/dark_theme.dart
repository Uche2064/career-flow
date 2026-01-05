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
    titleLarge: GoogleFonts.poppins(
      color: AppColors.textOnDark,
      fontWeight: FontWeight.bold,
    ),
    titleMedium: GoogleFonts.poppins(
      color: AppColors.textOnDark,
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: GoogleFonts.poppins(
      color: AppColors.textOnDark,
    ),
    bodyMedium: GoogleFonts.poppins(
      color: AppColors.textSecondary,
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
        borderRadius: BorderRadius.circular(8),
      ),
    ),
  ),

  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Color(0xFF1F2933),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide.none,
    ),
  ),
);
