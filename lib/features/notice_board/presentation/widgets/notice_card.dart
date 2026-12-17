import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/localization/locale_keys.g.dart';

import '../../../../core/utils/constants/app_sizer.dart';
import '../../../../core/utils/constants/app_spacing.dart';
import '../../../../core/utils/theme/custom_themes/app_color_extension.dart';
import '../../data/models/notice_model.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.onTap,
  });

  final NoticeModel notice;
  final bool isExpanded;
  final VoidCallback onTap;

  IconData _iconForCategory(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.exams => Icons.campaign_rounded,
      NoticeCategory.classes => Icons.videocam_rounded,
      NoticeCategory.general => Icons.description_rounded,
    };
  }

  @override
  Widget build(BuildContext context) {
    final isRead = notice.isRead;
    final colorScheme = context.colorScheme;
    final appColors = context.appColors;
    final languageCode = context.locale.languageCode;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Material(
          color: appColors.cardBackground,
          shape: RoundedRectangleBorder(
            borderRadius: AppSpacing.borderRadiusLg,
            side: BorderSide(
              color: isRead ? appColors.readBorder : appColors.unreadBorder,
              width: 1,
            ),
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: AppSpacing.borderRadiusLg,
            child: Padding(
              padding: AppSpacing.cardPadding,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: AppSpacing.noticeIconBoxSize,
                    height: AppSpacing.noticeIconBoxSize,
                    decoration: BoxDecoration(
                      color: isRead
                          ? appColors.readIconBackground
                          : appColors.unreadIconBackground,
                      borderRadius: AppSpacing.borderRadiusMd,
                    ),
                    child: Icon(
                      _iconForCategory(notice.category),
                      size: AppSpacing.noticeIconSize,
                      color: isRead ? appColors.readIcon : appColors.unreadIcon,
                    ),
                  ),
                  AppSpacing.gapW14,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          notice.localizedTitle(languageCode),
                          style: GoogleFonts.inter(
                            fontSize: 15.sp,
                            fontWeight:
                                isRead ? FontWeight.w500 : FontWeight.w600,
                            color: isRead
                                ? appColors.readTitle
                                : appColors.unreadTitle,
                            height: 1.25,
                          ),
                        ),
                        AppSpacing.gapH4,
                        Text(
                          '${notice.timeLabel} · ${notice.category.labelKey.tr()}',
                          style: GoogleFonts.inter(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w400,
                            color: isRead
                                ? appColors.readSubtitle
                                : appColors.unreadSubtitle,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!isRead) ...[
                    AppSpacing.gapW12,
                    Text(
                      LocaleKeys.notice_board_new_badge.tr(),
                      style: GoogleFonts.inter(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.primary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: isExpanded
              ? Padding(
                  padding: AppSpacing.cardExpandedOuterPadding,
                  child: Container(
                    padding: AppSpacing.cardExpandedInnerPadding,
                    decoration: BoxDecoration(
                      color: appColors.surfaceSubtle,
                      borderRadius: AppSpacing.borderRadiusMd,
                      border: Border.all(color: appColors.unreadBorder),
                    ),
                    child: Text(
                      notice.localizedBody(languageCode),
                      style: GoogleFonts.inter(
                        fontSize: 13.5.sp,
                        fontWeight: FontWeight.w400,
                        color: appColors.bodyText,
                        height: 1.5,
                      ),
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
