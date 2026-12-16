import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../constants/app_colors.dart';

class AppElevatedButtonTheme {
  AppElevatedButtonTheme._();

  static ElevatedButtonThemeData _baseTheme({
    required Color defaultTextColor,
    required Color disabledTextColor,
    required Color defaultBackgroundColor,
    required Color disabledBackgroundColor,
    required Color borderColor,
  }) {
    return ElevatedButtonThemeData(
      style: ButtonStyle(
        elevation: const WidgetStatePropertyAll(0),
        foregroundColor: WidgetStateProperty.resolveWith<Color>(
          (states) => states.contains(WidgetState.disabled)
              ? disabledTextColor
              : defaultTextColor,
        ),
        backgroundColor: WidgetStateProperty.resolveWith<Color>(
          (states) => states.contains(WidgetState.disabled)
              ? disabledBackgroundColor
              : defaultBackgroundColor,
        ),
        side: WidgetStateProperty.resolveWith<BorderSide>(
          (states) => BorderSide(
            color: states.contains(WidgetState.disabled)
                ? disabledBackgroundColor
                : borderColor,
          ),
        ),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        ),
        textStyle: WidgetStatePropertyAll(
          GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  static final ElevatedButtonThemeData lightElevatedButtonTheme = _baseTheme(
    defaultTextColor: AppColors.textWhite,
    disabledTextColor: AppColors.disabledTextLight,
    defaultBackgroundColor: AppColors.primary,
    disabledBackgroundColor: AppColors.disabledLight,
    borderColor: AppColors.primary,
  );

  static final ElevatedButtonThemeData darkElevatedButtonTheme = _baseTheme(
    defaultTextColor: AppColors.onPrimaryDark,
    disabledTextColor: AppColors.disabledTextDark,
    defaultBackgroundColor: AppColors.primaryDark,
    disabledBackgroundColor: AppColors.disabledDark,
    borderColor: AppColors.primaryDark,
  );
}
