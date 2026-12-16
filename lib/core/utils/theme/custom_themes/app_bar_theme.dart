import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../constants/app_colors.dart';

class AppBarThemeData {
  AppBarThemeData._();

  static AppBarTheme _baseAppBarTheme({
    required Color backgroundColor,
    required Color iconColor,
    required Color titleColor,
    required Color surfaceTintColor,
    required SystemUiOverlayStyle systemOverlayStyle,
  }) {
    return AppBarTheme(
      foregroundColor: titleColor,
      surfaceTintColor: surfaceTintColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: backgroundColor,
      iconTheme: IconThemeData(color: iconColor),
      titleTextStyle: GoogleFonts.inter(
        color: titleColor,
        fontSize: 20.0,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
      ),
      actionsIconTheme: IconThemeData(color: iconColor),
      centerTitle: true,
      systemOverlayStyle: systemOverlayStyle,
    );
  }

  static final AppBarTheme lightAppBarTheme = _baseAppBarTheme(
    backgroundColor: AppColors.primaryBackground,
    iconColor: AppColors.textPrimary,
    titleColor: AppColors.textPrimary,
    surfaceTintColor: Colors.transparent,
    systemOverlayStyle: SystemUiOverlayStyle.dark,
  );

  static final AppBarTheme darkAppBarTheme = _baseAppBarTheme(
    backgroundColor: AppColors.backgroundDark,
    iconColor: AppColors.textPrimaryDark,
    titleColor: AppColors.textPrimaryDark,
    surfaceTintColor: Colors.transparent,
    systemOverlayStyle: SystemUiOverlayStyle.light,
  );
}
