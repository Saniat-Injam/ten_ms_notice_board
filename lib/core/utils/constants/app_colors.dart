import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand Colors
  static const Color primary = Color(0xFF0891B2);
  static const Color primaryDark = Color(0xFF22D3EE);
  static const Color primaryPressed = Color(0xFF0E7490);
  static const Color primaryTint = Color(0xFFE6F6FA);
  static const Color primaryTintDark = Color(0xFF0E3A4A);
  static const Color onPrimaryDark = Color(0xFF062835);
  static const Color secondary = Color(0xFF1BBFDC);
  static const Color darkInk = Color(0xFF0F2530);
  static const Color splashDarkBlue = Color(0xFF0A1E38);
  static const Color splashBlack = Color(0xFF000000);

  // Gradients
  static const Gradient splashBackgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.45, 1.0],
    colors: [
      splashDarkBlue,
      darkInk,
      splashBlack,
    ],
  );

  static const Gradient linearGradient = LinearGradient(
    begin: Alignment(0.0, 0.0),
    end: Alignment(0.707, -0.707),
    colors: [
      Color(0xFFFFFA9E),
      Color(0xFFFAD0C4),
      Color(0xFFFAD0C4),
    ],
  );

  // Light Mode Surfaces & Backgrounds
  static const Color primaryBackground = Color(0xFFFFFFFF);
  static const Color backgroundLight = Color(0xFFF9FAFB);
  static const Color surfaceLight = Color(0xFFF8FAFC);
  static const Color surfaceSubtleLight = Color(0xFFF1F5F9);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE2E8F0);
  static const Color borderSubtleLight = Color(0xFFECEFF3);
  static const Color chipBorderLight = Color(0xFFCBD5E1);

  // Dark Mode Surfaces & Backgrounds
  static const Color backgroundDark = Color(0xFF0B1117);
  static const Color surfaceDark = Color(0xFF131C26);
  static const Color surfaceElevatedDark = Color(0xFF1E293B);
  static const Color surfaceSubtleDark = Color(0xFF16202C);
  static const Color cardDark = Color(0xFF131C26);
  static const Color borderDark = Color(0xFF293548);
  static const Color borderSubtleDark = Color(0xFF1E293B);
  static const Color chipBorderDark = Color(0xFF334155);

  // Light Mode Text & Icon Colors
  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textMutedLight = Color(0xFF9CA3AF);
  static const Color textSubtleLight = Color(0xFFC0C7D1);
  static const Color textBodyLight = Color(0xFF334155);
  static const Color chipTextLight = Color(0xFF374151);
  static const Color iconReadLight = Color(0xFFD1D5DB);

  // Dark Mode Text & Icon Colors
  static const Color textPrimaryDark = Color(0xFFF1F5F9);
  static const Color textSecondaryDark = Color(0xFF94A3B8);
  static const Color textMutedDark = Color(0xFF64748B);
  static const Color textSubtleDark = Color(0xFF475569);
  static const Color textBodyDark = Color(0xFFCBD5E1);
  static const Color chipTextDark = Color(0xFFE2E8F0);
  static const Color iconReadDark = Color(0xFF475569);

  // Legacy / Utility Text Colors
  static const Color textYellow = Color(0xFFFFAB4C);
  static const Color textGrey = Color(0xFFA59F92);
  static const Color textWhite = Color(0xFFFFFFFF);

  // Legacy Container Colors
  static const Color containerBackground = Color(0xFFD9D9D9);
  static const Color containerBackground1 = Color(0xFFF9F9FB);

  // Semantic & Status Colors
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFE5484D);
  static const Color errorAlert = Color(0xFFE5484D);
  static const Color errorDark = Color(0xFFF87171);
  static const Color info = Color(0xFF29B6F6);
  static const Color linkBlue = Color(0xFF2972FF);

  // Floating Banner Colors
  static const Color bannerBackgroundLight = Color(0xFF1A222D);
  static const Color bannerBackgroundDark = Color(0xFF1E293B);
  static const Color bannerActionAccent = Color(0xFFFBBF24);

  // Shimmer & State Badge Colors
  static const Color shimmerBaseLight = Color(0xFFE0E5EE);
  static const Color shimmerHighlightLight = Color(0xFFF3F6FA);
  static const Color shimmerBaseDark = Color(0xFF1E293B);
  static const Color shimmerHighlightDark = Color(0xFF2D3B4F);

  static const Color emptyBadgeLight = Color(0xFFD8EFF4);
  static const Color emptyBadgeDark = Color(0xFF0E3A4A);
  static const Color errorBadgeLight = Color(0xFFFBE9E7);
  static const Color errorBadgeDark = Color(0xFF3B1D22);
  static const Color stateBadgeIconLight = Color(0xFF64748B);
  static const Color stateBadgeIconDark = Color(0xFFCBD5E1);
  static const Color errorBadgeIconDark = Color(0xFFF87171);

  // Input Field Colors
  static const Color textFormFieldBorder = Color(0xFFD9D9D9);
  static const Color inputFillLight = Color(0xFFF9FAFB);
  static const Color inputFillDark = Color(0xFF16202C);
  static const Color disabledLight = Color(0xFFE2E8F0);
  static const Color disabledTextLight = Color(0xFF94A3B8);
  static const Color disabledDark = Color(0xFF1E293B);
  static const Color disabledTextDark = Color(0xFF475569);
}
