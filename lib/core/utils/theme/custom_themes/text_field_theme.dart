import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../constants/app_colors.dart';

class AppTextFormFieldTheme {
  AppTextFormFieldTheme._();

  static InputDecorationTheme _baseInputDecorationTheme({
    required Color fillColor,
    required Color labelColor,
    required Color hintColor,
    required Color errorColor,
    required Color focusedErrorColor,
    required Color prefixIconColor,
    required Color suffixIconColor,
    required Color borderColor,
    required Color enabledBorderColor,
    required Color focusedBorderColor,
    required Color errorBorderColor,
    required Color focusedErrorBorderColor,
  }) {
    final radius = BorderRadius.circular(12);
    return InputDecorationTheme(
      filled: true,
      fillColor: fillColor,
      errorMaxLines: 3,
      prefixIconColor: prefixIconColor,
      suffixIconColor: suffixIconColor,
      labelStyle: GoogleFonts.inter(fontSize: 14, color: labelColor),
      hintStyle: GoogleFonts.inter(fontSize: 14, color: hintColor),
      errorStyle: GoogleFonts.inter(fontSize: 12, color: errorColor),
      floatingLabelStyle: GoogleFonts.inter(
        color: labelColor.withValues(alpha: 0.9),
      ),
      border: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: enabledBorderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: focusedBorderColor, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: errorBorderColor),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: focusedErrorBorderColor, width: 1.5),
      ),
    );
  }

  static final InputDecorationTheme lightInputDecorationTheme =
      _baseInputDecorationTheme(
    fillColor: AppColors.inputFillLight,
    labelColor: AppColors.textPrimary,
    hintColor: AppColors.textSecondary,
    errorColor: AppColors.error,
    focusedErrorColor: AppColors.warning,
    prefixIconColor: AppColors.textSecondary,
    suffixIconColor: AppColors.textSecondary,
    borderColor: AppColors.borderLight,
    enabledBorderColor: AppColors.borderLight,
    focusedBorderColor: AppColors.primary,
    errorBorderColor: AppColors.error,
    focusedErrorBorderColor: AppColors.warning,
  );

  static final InputDecorationTheme darkInputDecorationTheme =
      _baseInputDecorationTheme(
    fillColor: AppColors.inputFillDark,
    labelColor: AppColors.textPrimaryDark,
    hintColor: AppColors.textSecondaryDark,
    errorColor: AppColors.errorDark,
    focusedErrorColor: AppColors.warning,
    prefixIconColor: AppColors.textSecondaryDark,
    suffixIconColor: AppColors.textSecondaryDark,
    borderColor: AppColors.chipBorderDark,
    enabledBorderColor: AppColors.chipBorderDark,
    focusedBorderColor: AppColors.primaryDark,
    errorBorderColor: AppColors.errorDark,
    focusedErrorBorderColor: AppColors.warning,
  );
}
