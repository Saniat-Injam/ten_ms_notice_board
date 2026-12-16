import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';

/// Semantic color tokens for Light and Dark mode that complement Material [ColorScheme].
@immutable
class AppColorExtension extends ThemeExtension<AppColorExtension> {
  const AppColorExtension({
    required this.cardBackground,
    required this.surfaceSubtle,
    required this.unreadIconBackground,
    required this.readIconBackground,
    required this.unreadBorder,
    required this.readBorder,
    required this.unreadTitle,
    required this.readTitle,
    required this.unreadSubtitle,
    required this.readSubtitle,
    required this.unreadIcon,
    required this.readIcon,
    required this.bodyText,
    required this.mutedText,
    required this.chipBorder,
    required this.chipUnselectedText,
    required this.inputFill,
    required this.inputBorder,
    required this.bannerBackground,
    required this.bannerText,
    required this.bannerAction,
    required this.linkColor,
    required this.shimmerBase,
    required this.shimmerHighlight,
    required this.emptyBadgeBackground,
    required this.emptyBadgeIcon,
    required this.errorBadgeBackground,
    required this.errorBadgeIcon,
  });

  final Color cardBackground;
  final Color surfaceSubtle;
  final Color unreadIconBackground;
  final Color readIconBackground;
  final Color unreadBorder;
  final Color readBorder;
  final Color unreadTitle;
  final Color readTitle;
  final Color unreadSubtitle;
  final Color readSubtitle;
  final Color unreadIcon;
  final Color readIcon;
  final Color bodyText;
  final Color mutedText;
  final Color chipBorder;
  final Color chipUnselectedText;
  final Color inputFill;
  final Color inputBorder;
  final Color bannerBackground;
  final Color bannerText;
  final Color bannerAction;
  final Color linkColor;
  final Color shimmerBase;
  final Color shimmerHighlight;
  final Color emptyBadgeBackground;
  final Color emptyBadgeIcon;
  final Color errorBadgeBackground;
  final Color errorBadgeIcon;

  static const AppColorExtension light = AppColorExtension(
    cardBackground: AppColors.cardLight,
    surfaceSubtle: AppColors.surfaceLight,
    unreadIconBackground: AppColors.surfaceSubtleLight,
    readIconBackground: AppColors.surfaceLight,
    unreadBorder: AppColors.borderLight,
    readBorder: AppColors.borderSubtleLight,
    unreadTitle: AppColors.textPrimary,
    readTitle: AppColors.textMutedLight,
    unreadSubtitle: AppColors.textSecondary,
    readSubtitle: AppColors.textSubtleLight,
    unreadIcon: AppColors.textBodyLight,
    readIcon: AppColors.iconReadLight,
    bodyText: AppColors.textBodyLight,
    mutedText: AppColors.textMutedLight,
    chipBorder: AppColors.chipBorderLight,
    chipUnselectedText: AppColors.chipTextLight,
    inputFill: AppColors.inputFillLight,
    inputBorder: AppColors.borderLight,
    bannerBackground: AppColors.bannerBackgroundLight,
    bannerText: AppColors.textWhite,
    bannerAction: AppColors.bannerActionAccent,
    linkColor: AppColors.linkBlue,
    shimmerBase: AppColors.shimmerBaseLight,
    shimmerHighlight: AppColors.shimmerHighlightLight,
    emptyBadgeBackground: AppColors.emptyBadgeLight,
    emptyBadgeIcon: AppColors.stateBadgeIconLight,
    errorBadgeBackground: AppColors.errorBadgeLight,
    errorBadgeIcon: AppColors.stateBadgeIconLight,
  );

  static const AppColorExtension dark = AppColorExtension(
    cardBackground: AppColors.cardDark,
    surfaceSubtle: AppColors.surfaceSubtleDark,
    unreadIconBackground: AppColors.surfaceElevatedDark,
    readIconBackground: AppColors.surfaceSubtleDark,
    unreadBorder: AppColors.borderDark,
    readBorder: AppColors.borderSubtleDark,
    unreadTitle: AppColors.textPrimaryDark,
    readTitle: AppColors.textMutedDark,
    unreadSubtitle: AppColors.textSecondaryDark,
    readSubtitle: AppColors.textSubtleDark,
    unreadIcon: AppColors.textBodyDark,
    readIcon: AppColors.iconReadDark,
    bodyText: AppColors.textBodyDark,
    mutedText: AppColors.textMutedDark,
    chipBorder: AppColors.chipBorderDark,
    chipUnselectedText: AppColors.chipTextDark,
    inputFill: AppColors.inputFillDark,
    inputBorder: AppColors.chipBorderDark,
    bannerBackground: AppColors.bannerBackgroundDark,
    bannerText: AppColors.textPrimaryDark,
    bannerAction: AppColors.bannerActionAccent,
    linkColor: AppColors.primaryDark,
    shimmerBase: AppColors.shimmerBaseDark,
    shimmerHighlight: AppColors.shimmerHighlightDark,
    emptyBadgeBackground: AppColors.emptyBadgeDark,
    emptyBadgeIcon: AppColors.stateBadgeIconDark,
    errorBadgeBackground: AppColors.errorBadgeDark,
    errorBadgeIcon: AppColors.errorBadgeIconDark,
  );

  @override
  AppColorExtension copyWith({
    Color? cardBackground,
    Color? surfaceSubtle,
    Color? unreadIconBackground,
    Color? readIconBackground,
    Color? unreadBorder,
    Color? readBorder,
    Color? unreadTitle,
    Color? readTitle,
    Color? unreadSubtitle,
    Color? readSubtitle,
    Color? unreadIcon,
    Color? readIcon,
    Color? bodyText,
    Color? mutedText,
    Color? chipBorder,
    Color? chipUnselectedText,
    Color? inputFill,
    Color? inputBorder,
    Color? bannerBackground,
    Color? bannerText,
    Color? bannerAction,
    Color? linkColor,
    Color? shimmerBase,
    Color? shimmerHighlight,
    Color? emptyBadgeBackground,
    Color? emptyBadgeIcon,
    Color? errorBadgeBackground,
    Color? errorBadgeIcon,
  }) {
    return AppColorExtension(
      cardBackground: cardBackground ?? this.cardBackground,
      surfaceSubtle: surfaceSubtle ?? this.surfaceSubtle,
      unreadIconBackground: unreadIconBackground ?? this.unreadIconBackground,
      readIconBackground: readIconBackground ?? this.readIconBackground,
      unreadBorder: unreadBorder ?? this.unreadBorder,
      readBorder: readBorder ?? this.readBorder,
      unreadTitle: unreadTitle ?? this.unreadTitle,
      readTitle: readTitle ?? this.readTitle,
      unreadSubtitle: unreadSubtitle ?? this.unreadSubtitle,
      readSubtitle: readSubtitle ?? this.readSubtitle,
      unreadIcon: unreadIcon ?? this.unreadIcon,
      readIcon: readIcon ?? this.readIcon,
      bodyText: bodyText ?? this.bodyText,
      mutedText: mutedText ?? this.mutedText,
      chipBorder: chipBorder ?? this.chipBorder,
      chipUnselectedText: chipUnselectedText ?? this.chipUnselectedText,
      inputFill: inputFill ?? this.inputFill,
      inputBorder: inputBorder ?? this.inputBorder,
      bannerBackground: bannerBackground ?? this.bannerBackground,
      bannerText: bannerText ?? this.bannerText,
      bannerAction: bannerAction ?? this.bannerAction,
      linkColor: linkColor ?? this.linkColor,
      shimmerBase: shimmerBase ?? this.shimmerBase,
      shimmerHighlight: shimmerHighlight ?? this.shimmerHighlight,
      emptyBadgeBackground: emptyBadgeBackground ?? this.emptyBadgeBackground,
      emptyBadgeIcon: emptyBadgeIcon ?? this.emptyBadgeIcon,
      errorBadgeBackground: errorBadgeBackground ?? this.errorBadgeBackground,
      errorBadgeIcon: errorBadgeIcon ?? this.errorBadgeIcon,
    );
  }

  @override
  AppColorExtension lerp(ThemeExtension<AppColorExtension>? other, double t) {
    if (other is! AppColorExtension) return this;
    return AppColorExtension(
      cardBackground: Color.lerp(cardBackground, other.cardBackground, t)!,
      surfaceSubtle: Color.lerp(surfaceSubtle, other.surfaceSubtle, t)!,
      unreadIconBackground:
          Color.lerp(unreadIconBackground, other.unreadIconBackground, t)!,
      readIconBackground:
          Color.lerp(readIconBackground, other.readIconBackground, t)!,
      unreadBorder: Color.lerp(unreadBorder, other.unreadBorder, t)!,
      readBorder: Color.lerp(readBorder, other.readBorder, t)!,
      unreadTitle: Color.lerp(unreadTitle, other.unreadTitle, t)!,
      readTitle: Color.lerp(readTitle, other.readTitle, t)!,
      unreadSubtitle: Color.lerp(unreadSubtitle, other.unreadSubtitle, t)!,
      readSubtitle: Color.lerp(readSubtitle, other.readSubtitle, t)!,
      unreadIcon: Color.lerp(unreadIcon, other.unreadIcon, t)!,
      readIcon: Color.lerp(readIcon, other.readIcon, t)!,
      bodyText: Color.lerp(bodyText, other.bodyText, t)!,
      mutedText: Color.lerp(mutedText, other.mutedText, t)!,
      chipBorder: Color.lerp(chipBorder, other.chipBorder, t)!,
      chipUnselectedText:
          Color.lerp(chipUnselectedText, other.chipUnselectedText, t)!,
      inputFill: Color.lerp(inputFill, other.inputFill, t)!,
      inputBorder: Color.lerp(inputBorder, other.inputBorder, t)!,
      bannerBackground:
          Color.lerp(bannerBackground, other.bannerBackground, t)!,
      bannerText: Color.lerp(bannerText, other.bannerText, t)!,
      bannerAction: Color.lerp(bannerAction, other.bannerAction, t)!,
      linkColor: Color.lerp(linkColor, other.linkColor, t)!,
      shimmerBase: Color.lerp(shimmerBase, other.shimmerBase, t)!,
      shimmerHighlight: Color.lerp(shimmerHighlight, other.shimmerHighlight, t)!,
      emptyBadgeBackground:
          Color.lerp(emptyBadgeBackground, other.emptyBadgeBackground, t)!,
      emptyBadgeIcon: Color.lerp(emptyBadgeIcon, other.emptyBadgeIcon, t)!,
      errorBadgeBackground:
          Color.lerp(errorBadgeBackground, other.errorBadgeBackground, t)!,
      errorBadgeIcon: Color.lerp(errorBadgeIcon, other.errorBadgeIcon, t)!,
    );
  }
}

/// Convenience getters for accessing [ThemeData], [ColorScheme], [TextTheme],
/// and [AppColorExtension] from [BuildContext].
extension ThemeContextExtension on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;
  AppColorExtension get appColors =>
      Theme.of(this).extension<AppColorExtension>() ?? AppColorExtension.light;
}
