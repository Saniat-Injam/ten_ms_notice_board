import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/localization/locale_keys.g.dart';

import '../../../../core/utils/constants/app_sizer.dart';
import '../../../../core/utils/constants/app_spacing.dart';
import '../../../../core/utils/theme/custom_themes/app_color_extension.dart';

class NoticeErrorState extends StatelessWidget {
  const NoticeErrorState({
    super.key,
    required this.onRetry,
  });

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final appColors = context.appColors;

    return Center(
      child: Padding(
        padding: AppSpacing.screenHorizontal,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: AppSpacing.stateBadgeSize,
              height: AppSpacing.stateBadgeSize,
              decoration: BoxDecoration(
                color: appColors.errorBadgeBackground,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.warning_amber_rounded,
                size: AppSpacing.stateBadgeIconSize,
                color: appColors.errorBadgeIcon,
              ),
            ),
            AppSpacing.gapH18,
            Text(
              LocaleKeys.notice_board_error_title.tr(),
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                color: colorScheme.onSurface,
                letterSpacing: -0.2,
              ),
            ),
            AppSpacing.gapH8,
            Text(
              LocaleKeys.notice_board_error_subtitle.tr(),
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 14.5.sp,
                fontWeight: FontWeight.w400,
                color: colorScheme.onSurfaceVariant,
                height: 1.45,
              ),
            ),
            AppSpacing.gapH18,
            Material(
              color: colorScheme.primary,
              shape: const StadiumBorder(),
              child: InkWell(
                onTap: onRetry,
                customBorder: const StadiumBorder(),
                child: Padding(
                  padding: AppSpacing.retryButtonPadding,
                  child: Text(
                    LocaleKeys.common_retry.tr(),
                    style: GoogleFonts.inter(
                      fontSize: 14.5.sp,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onPrimary,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
