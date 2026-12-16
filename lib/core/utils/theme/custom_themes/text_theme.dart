import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../constants/app_colors.dart';

class AppTextTheme {
  AppTextTheme._();

  static TextTheme _buildTextTheme({
    required Color primaryColor,
    required Color bodyColor,
    required Color secondaryColor,
    required Color mutedColor,
  }) {
    return GoogleFonts.interTextTheme(
      TextTheme(
        displayLarge: TextStyle(
          fontSize: 57.0,
          fontWeight: FontWeight.w700,
          color: primaryColor,
          letterSpacing: -0.25,
        ),
        displayMedium: TextStyle(
          fontSize: 45.0,
          fontWeight: FontWeight.w600,
          color: primaryColor,
        ),
        displaySmall: TextStyle(
          fontSize: 36.0,
          fontWeight: FontWeight.w500,
          color: primaryColor,
        ),
        headlineLarge: TextStyle(
          fontSize: 32.0,
          fontWeight: FontWeight.w700,
          color: primaryColor,
        ),
        headlineMedium: TextStyle(
          fontSize: 28.0,
          fontWeight: FontWeight.w600,
          color: primaryColor,
        ),
        headlineSmall: TextStyle(
          fontSize: 24.0,
          fontWeight: FontWeight.w600,
          color: primaryColor,
        ),
        titleLarge: TextStyle(
          fontSize: 22.0,
          fontWeight: FontWeight.w700,
          color: primaryColor,
          letterSpacing: -0.3,
        ),
        titleMedium: TextStyle(
          fontSize: 16.0,
          fontWeight: FontWeight.w600,
          color: primaryColor,
        ),
        titleSmall: TextStyle(
          fontSize: 14.0,
          fontWeight: FontWeight.w600,
          color: primaryColor,
        ),
        bodyLarge: TextStyle(
          fontSize: 16.0,
          fontWeight: FontWeight.w400,
          color: bodyColor,
        ),
        bodyMedium: TextStyle(
          fontSize: 14.0,
          fontWeight: FontWeight.w400,
          color: bodyColor,
        ),
        bodySmall: TextStyle(
          fontSize: 12.0,
          fontWeight: FontWeight.w400,
          color: secondaryColor,
        ),
        labelLarge: TextStyle(
          fontSize: 14.0,
          fontWeight: FontWeight.w600,
          color: primaryColor,
        ),
        labelMedium: TextStyle(
          fontSize: 12.0,
          fontWeight: FontWeight.w500,
          color: secondaryColor,
        ),
        labelSmall: TextStyle(
          fontSize: 11.0,
          fontWeight: FontWeight.w500,
          color: mutedColor,
        ),
      ),
    );
  }

  static final TextTheme lightTextTheme = _buildTextTheme(
    primaryColor: AppColors.textPrimary,
    bodyColor: AppColors.textBodyLight,
    secondaryColor: AppColors.textSecondary,
    mutedColor: AppColors.textMutedLight,
  );

  static final TextTheme darkTextTheme = _buildTextTheme(
    primaryColor: AppColors.textPrimaryDark,
    bodyColor: AppColors.textBodyDark,
    secondaryColor: AppColors.textSecondaryDark,
    mutedColor: AppColors.textMutedDark,
  );
}
