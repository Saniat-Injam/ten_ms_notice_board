import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/localization/locale_keys.g.dart';
import '../../../../core/utils/constants/app_sizer.dart';
import '../../../../core/utils/constants/app_spacing.dart';
import '../../../../core/utils/theme/custom_themes/app_color_extension.dart';
import '../../data/models/notice_model.dart';

class NoticeEmptyState extends StatelessWidget {
  const NoticeEmptyState({super.key, this.selectedFilter = NoticeFilter.all});

  final NoticeFilter selectedFilter;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final appColors = context.appColors;
    final isUnreadFilter = selectedFilter == NoticeFilter.unread;

    final title = isUnreadFilter
        ? LocaleKeys.notice_board_unread_empty_title.tr()
        : LocaleKeys.notice_board_empty_title.tr();
    final subtitle = isUnreadFilter
        ? LocaleKeys.notice_board_unread_empty_subtitle.tr()
        : LocaleKeys.notice_board_empty_subtitle.tr();
    final icon = isUnreadFilter
        ? Icons.check_circle_outline_rounded
        : Icons.campaign_rounded;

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
                color: appColors.emptyBadgeBackground,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: AppSpacing.stateBadgeIconSize,
                color: isUnreadFilter
                    ? colorScheme.primary
                    : appColors.emptyBadgeIcon,
              ),
            ),
            AppSpacing.gapH18,
            Text(
              title,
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
              subtitle,
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 14.5.sp,
                fontWeight: FontWeight.w400,
                color: colorScheme.onSurfaceVariant,
                height: 1.45,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
